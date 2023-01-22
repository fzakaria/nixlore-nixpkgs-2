From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] swift: bootstrap using system stdlib
Date: Sun, 22 Jan 2023 02:57:54 +0000
Message-ID: <211908.rc1083382989@nixpkgs.nixlore.dev>
In-Reply-To: <211908.patch.7220d26ed5d2@nixpkgs.nixlore.dev>
References: <211908@nixpkgs.nixlore.dev> <211908.patch.7220d26ed5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211908#discussion_r1083382989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -395,17 +410,31 @@ in stdenv.mkDerivation {
> [...]
>      #   required to build the stdlib.
>      # - SWIFT_STDLIB_ENABLE_OBJC_INTEROP is set explicitely because its check
>      #   is buggy. (Uses SWIFT_HOST_VARIANT_SDK before initialized.)
>      #   Fixed in: https://github.com/apple/swift/commit/84083afef1de5931904d5c815d53856cdb3fb232
>      cmakeFlags="
>        -GNinja
> -      -DBOOTSTRAPPING_MODE=BOOTSTRAPPING
> +      -DBOOTSTRAPPING_MODE=${if stdenv.isDarwin then "BOOTSTRAPPING-WITH-HOSTLIBS" else "BOOTSTRAPPING"}

```suggestion
      -DBOOTSTRAPPING_MODE=BOOTSTRAPPING${lib.optionalStrin stdenv.isDarwin "-WITH-HOSTLIBS"}
```
