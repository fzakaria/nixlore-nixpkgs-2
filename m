From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 14 Aug 2023 11:37:46 +0000
Message-ID: <246115.rc1293351710@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1278589888@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1278589888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1293351710
X-GitHub-Login: h7x4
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

I've fixed this up, while I've left the implementation of `[ ]` implicitly defaulting to list. There's also the explicit version `mkList`. You can see the effects of the update in the test. There are now functions in the lib of the format to mark a list as an array, and the array is properly typechecked in the rust code.

You should be able to do this now:

```nix
mkOption {
  description = "A list of foo";
  type = listOf format.type;
  apply = format.lib.mkArray;
};
```
