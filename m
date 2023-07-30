From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 16:36:13 +0000
Message-ID: <246115.rc1278589888@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278589888
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +        valueType = (oneOf [
> +          bool
> +          int
> +          float
> +          str
> +          path
> +          (attrsOf valueType)
> +          (listOf valueType)

I find the ambiguity in how to represent a Nix list very concerning.

Suppose I have a list with multiple types in it, and then I remove one. How should I know that I've just changed from a list to an array?

That's the best we can do with a generic type. If module authors want a better user experience, they should write out the options so that the code knows the relevant parts of the schema. (using freeformType)

If the generic type only accepts explicitly tagged lists, such as

```nix
{ _type = "libconfigList"; list = [ "a" 1 ]; }
# and
{ _type = "libconfigArray"; array = [ "a" "b" ]; }
```

... then we can recover the intended user experience by declaring options. Here's an example settings module:

```nix
submodule {
  freeformType = format.type;
  options = {
    foo = mkOption {
      description = "A list of foo";
      type = listOf format.type;   # or something more specific
      apply = x: { _type = "libconfigList"; list = x; };
    };
  };
}
```

This module would support a configuration like the following

```nix
{
  foo = [ 1 2 ];
}
```

and this would reliably produce a list, and never an array.
