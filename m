From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped: install gcc LTO plugin
Date: Sun, 28 Aug 2022 19:15:56 +0000
Message-ID: <188544.rc956770214@nixpkgs.nixlore.dev>
In-Reply-To: <188544.patch.30f980835899@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev> <188544.patch.30f980835899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544#discussion_r956770214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -214,6 +216,19 @@ stdenv.mkDerivation {
> [...]
> +  # Install linker plugin to make 'ar', 'ld' and friends auto-load
> +  # linker plugin to handle LTO bytecode without explicit --plugin
> +  # parameter.
> +  #
> +  # We can install the link only if our compiler's host and target
> +  # match binutils' host and target.
> +  postInstall = lib.optionalString (   stdenv.cc.stdenv.hostPlatform == stdenv.hostPlatform
> +                                    && stdenv.cc.stdenv.targetPlatform == stdenv.targetPlatform) ''

```suggestion
  postInstall = lib.optionalString (stdenv.cc.stdenv.hostPlatform == stdenv.hostPlatform
                                    && stdenv.cc.stdenv.targetPlatform == stdenv.targetPlatform) ''
```
