From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Mon, 05 Jun 2023 22:01:15 +0000
Message-ID: <234859.rc1218640327@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1218634812@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1218634812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1218640327
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -651,7 +651,7 @@ rec {
>          darwin = super.darwin.overrideScope (_: _: {
>            inherit (darwin) dyld ICU Libsystem Csu libiconv rewrite-tbd;
>          } // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
> -          inherit (darwin) binutils binutils-unwrapped cctools;
> +          inherit (darwin) binutils binutils-unwrapped cctools cctools-port;

I pushed a commit that drops `cctools` and left `cctools-port`.

```fish
$ nix-build --pure --no-out-link -A darwin.cctools -A darwin.cctools-port
/nix/store/3p2xdd5xmrc0qyi10lf95nbydcyprqy9-cctools-port-973.0.1
/nix/store/3p2xdd5xmrc0qyi10lf95nbydcyprqy9-cctools-port-973.0.1
```
