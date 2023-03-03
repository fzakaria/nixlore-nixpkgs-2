From: "AgathaSorceress" <AgathaSorceress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Fri, 03 Mar 2023 13:21:12 +0000
Message-ID: <198655.c1453525659@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1453525659
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this and this seems to unfortunately be more complicated than something like JSON/YAML, due to KDL nodes not only being key:value pairs, but also having arguments and properties.

Here's an example KDL document consisting of one node
```d
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)"
}
```
It could be represented in nix like this:
```nix
{
  thermal-paste = {
    properties = { amount = "3.5g"; };
    arguments = [ "NT-H1" ];
    children = { description = { arguments = [ "it tastes nice :)" ]; }; };
  };
}
```
by passing this attribute set to `builtins.toJSON`, we get:
```json
{
  "thermal-paste": {
    "arguments": [
      "NT-H1"
    ],
    "children": {
      "description": {
        "arguments": [
          "it tastes nice:)"
        ]
      }
    },
    "properties": {
      "amount": "3.5g"
    }
  }
}
```
Which is quite ugly, but could then be recursively parsed by an external program (either a custom implementation of `json2kdl` similar to `json2yaml`, or (this option might be easier) upstreaming it into `remarshal`).

The parser would need to make these assumptions:
- the JSON root element `{}` is equivalent to a KDL `Document`, and keys of that element are KDL `Node`s.
- each key in the root element represents the `Identifier` of the corresponding KDL `Node`, and its value represents the elements that come after the `Identifier`.
- each JSON object corresponding to a `Node` can have 3 optional fields: `arguments`, `properties` and `children`.
- If a key that represents a node is followed by an empty JSON object, it should be treated as a KDL `Node` with no fields, but not skipped.
- `arguments` can only be a list of `String`, `Number`, `Bool` or `Null` (not all elements have to be the same type)
- `properties` can only be an object where the key:value pairs represent `Identifier`s and `Value`s, but not `Node`s
- `children` can only be a list of `Node`s, parsed the same way as `Node`s at the root of the object.

Parsing the actual values should not be a problem, as there are already quite a few KDL libraries for most common languages.
KDL's 4 data types should not be a problem either, as both Nix and JSON have them, but `Null` might be tricky due to some parsers making the assumption that "explicit absence of a value" and "a value not being specified" are the same.

### Potential problems
- This requires JSON objects to follow a strict format, rather than being able to parse any generic JSON object into a KDL document
- [JSON-in-KDL](https://github.com/kdl-org/kdl/blob/main/JSON-IN-KDL.md) already exists, however its purposes is to embed JSON *in* KDL, not convert JSON *to* KDL. Creating a program that does the latter could make this confusing (especially in a context of an existing project not strictly related to this specific issue, such as `remarshal`).
- Adding `json2kdl` to `remarshal` would likely require a significant amount of work, as not only `json2kdl` would have to be implemented but every permutation of `{cbor,json,msgpack,toml,yaml,kdl}2{cbor,json,msgpack,toml,yaml,kdl}`
- I did not find a good way to represent comments and type annotations, however they could probably be left out due to not being strictly necessary for the purpose of converting Nix to KDL for configuration files.
- There does not seem to be a way to represent KDL in Nix while retaining the clean syntax. The JSON representation does not matter, as it is not exposed to the user, so I considered using nix functions (as they have a similar syntax) instead of attribute sets to represent nodes, but the function name needs to be defined somewhere to not be a syntax error. Another alternative is something like this:
```nix
node = name: arguments: properties: children: { ${name} = { inherit arguments properties children; }; }
```
```nix
node "thermal-paste" [ "NT-H1" ] { amount = "3.5g"; } [
  (node "description" ["it tastes nice :)"] { } [ ])
]
```
which has the downside of the `node` function having to be in scope.
It is also possible to add default values to avoid the `{ } [ ]` at the end, but doing so would return us to the original syntax (but worse):
```nix
node = {name, arguments ? [], properties ? {}, children ? []}: { ${name} = { inherit arguments properties children; }; }
```
```nix
node {
  name = "thermal-paste";
  arguments = [ "NT-H1" ];
  properties = { amount = "3.5g"; };
  children = [
    (node {
      name = "description";
      arguments = [ "it tastes nice :)" ];
    })
  ];
}
```
