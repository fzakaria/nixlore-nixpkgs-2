From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Wed, 09 Aug 2023 19:52:39 +0000
Message-ID: <246939.c1672054869@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1672054869
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the use case [you linked to](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/misc/bees.nix#L9) does make sense. It would be good to find some more examples though to really justify needing a new type for this.

If we do need it though, I would like these properties from the implementation:
- The type documentation should show:
  - All supported input values (including the ones they map to)
  - What output values they map to
  - The type of the output values
  Something like this:
  > integer or a string coerced to one, one of 0 ("foo", "bar"), 1 ("baz"), 2, 3
- The type doesn't need to support mapping non-strings for now, but its interface should be changeable to do so in the future
  This means that the interface might look like this:
  ```nix
  types.enumWith {
    # This could be added in the future when non-strings are supported
    # coercedType = string;
    finalType = int;
    # If non-strings were supported, this would require the `coercedType` to be `string`
    attributeMap = {
      foo = 0;
      bar = 0;
      baz = 1;
    };
    # This could be added in the future to support non-strings
    #map = [
    #  { input = "foo"; output = 0; }
    #  { input = "bar"; output = 0; }
    #  { input = "baz"; output = 1; }
    #];
  }
- Allow defining `enum` in terms of such an `enumWith` without breaking changes.
- If possible, also allow defining `coercedTo` in terms of such an `enumWith` without breaking changes
