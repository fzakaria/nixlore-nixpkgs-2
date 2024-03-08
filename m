From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Fri, 08 Mar 2024 15:55:04 +0000
Message-ID: <198655.c1985943125@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1985943125
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be represented in nix like this:
> 
> ```nix
> {
>   thermal-paste = {
>     properties = { amount = "3.5g"; };
>     arguments = [ "NT-H1" ];
>     children = { description = { arguments = [ "it tastes nice :)" ]; }; };
>   };
> }
> ```

Note that this representation makes the assumption that each node identifier can only occur once per parent, which is not necessarily the case in KDL.
This representation also does not necessarily preserve the order of nodes (unless the order of attributes is somehow preserved consistently in Nix?), [which *is* significant in KDL](https://github.com/kdl-org/kdl/blob/cfd86ce70a52cdd030eb84de1afa886471e0952c/SPEC.md?plain=1#L74).

As far as I can tell, the proposed function representation (referenced below for clarity) would solve this issue, but I'm not sure how to properly implement this in `pkgs.formats`.

> ```nix
> node = name: arguments: properties: children: { ${name} = { inherit arguments properties children; }; }
> ```

I've played around with integrating the proposed attrset representation into `pkgs.formats` using @AgathaSorceress's [`json2kdl`](https://github.com/AgathaSorceress/json2kdl) program until I noticed this issue, and could provide this experimentation for reference.

To expand on representing KDL documents as attrsets, which seems to be the preferred/required representation for `pkgs.formats`, it is probably necessary to represent the document and all lists of children as actual Nix lists instead of attrsets, to allow duplicate identifiers and preserving order. The representation of nodes inside this list could be something like this:

```nix
{
  identifier = "thermal-paste";
  properties = { amount = "3.5g"; };
  arguments = [ "NT-H1" ];
  children = [
    {
      identifier = "description";
      arguments = [ "it tastes nice :)" ];
    }
  ];
}
```

Using this representation, it would also be very easy to provide an additional `node` helper function that can convert the more idiomatic function call syntax into this structure:

```nix
node = identifier: arguments: properties: children: { inherit identifier arguments properties children; }
```

or even:

```nix
node = {identifier, arguments ? [], properties ? {}, children ? []}: { inherit identifier arguments properties children; }
```

I will try to further experiment with this, and might try to upstream it if I manage to create a working implementation.
