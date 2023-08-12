From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 14:06:29 +0000
Message-ID: <246939.c1675930601@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1675930601
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It gives no access to the original value, and that could be a forward compatibility problem

Could you please explain? Provided mapping is shown in the documentation, and can be extracted from a `enumWith` instance using it's functor.

> The type doesn't need to support mapping non-strings for now, but its interface should be changeable to do so in the future.

I modified `enumWith` to take a any list of input-output pairs, and also added dedicated `enumAttrs` function to accept an attrset. Is this appropriate?

>  If possible, also allow defining coercedTo in terms of such an enumWith without breaking changes.

I have implemented `enumWith` which integrates `coercedTo` logic as you described, [here](https://github.com/NixOS/nixpkgs/blob/4b95f70dd23b01d2691f9913553c35d50b4d41f4/lib/types.nix#L852).

Though I think such an approach unnecessarily overcomplicated as it can be declared using type composition and `simpleEnumWith` (that maps input-ouput pairs only, see my latest commit):

```nix 
{
  coercedType ? anything,
  coerceFunc ? null,
  finalType ? enum (catAttrs "input" mapping),
  mapping ? []
}:
  if finalType.name == "nothing" then
    simpleEnumWith mapping
  else if isNull coerceFunc then
    either finalType (simpleEnumWith mapping)
  else
    either (coercedTo coercedType coerceFunc) (simpleEnumWith mapping)
``` 

There are use cases I considered:

* one of "bar"(0), "foo"(1) 

   * `simpleEnumWith mapping` 

   * `enumWith { finalType = nothing; } mapping` 

* one of 0, 1 or one of "bar"(0), "foo"(1)

   * `either (enum (attrValues mapping)) (simpleEnumWith mapping)` 

   * `enumWith {} mapping`

* signed integer or one of "bar"(0), "foo"(1)

   * `either int (simpleEnumWith mapping)` 

   * `enumWith { finalType = int; } (simpleEnumWith mapping)`  

* (signed integer or string convertible to it) or one of "bar"(0), "foo"(1)

   * `either (coercedTo str toInt int) (simpleEnumWith mapping)`

   * `enumWith { coercedType = str; coerceFunc = toInt; finalType = int; } (simpleEnumWith mapping)`
