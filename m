From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 03 Feb 2023 10:04:51 +0000
Message-ID: <194345.rc1095617946@nixpkgs.nixlore.dev>
In-Reply-To: <194345.patch.d1a2a16a3a02@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.patch.d1a2a16a3a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1095617946
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/default.nix b/pkgs/build-support/binary-cache/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +# For example, in the Nixpkgs repo:
> +# nix-build -E 'with import ./. {}; mkBinaryCache { rootPaths = [hello]; }'
> +
> +{ name ? "binary-cache"
> +, rootPaths
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
{ stdenvNoCC, buildPackages }:

# This function is for creating a flat-file binary cache, i.e. the kind created by
# nix copy --to file:///some/path and usable as a substituter (with the file:// prefix).

# For example, in the Nixpkgs repo:
# nix-build -E 'with import ./. {}; mkBinaryCache { rootPaths = [hello]; }'

{ name ? "binary-cache"
, rootPaths
}:

stdenvNoCC.mkDerivation {
```
