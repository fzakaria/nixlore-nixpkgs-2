From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocaml-ng.ocamlPackages=5F5=5F0.ocaml:_init_at_5?= =?utf-8?q?.0.0-=CE=B21?=
Date: Fri, 21 Oct 2022 15:50:47 +0000
Message-ID: <196150.rc1001947954@nixpkgs.nixlore.dev>
In-Reply-To: <196150.patch.001ff479f072@nixpkgs.nixlore.dev>
References: <196150@nixpkgs.nixlore.dev> <196150.patch.001ff479f072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196150#discussion_r1001947954
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -73,6 +73,7 @@ stdenv.mkDerivation (args // {
>    configurePlatforms = lib.optionals (lib.versionAtLeast version "4.08" && !(stdenv.isDarwin && stdenv.isAarch64)) [ "host" "target" ];
>    # x86_64-unknown-linux-musl-ld: -r and -pie may not be used together
>    hardeningDisable = lib.optional (lib.versionAtLeast version "4.09" && stdenv.hostPlatform.isMusl) "pie"
> +    ++ lib.optional (lib.versionAtLeast version "5.0" && stdenv.cc.isClang) "strictoverflow"

This line was not needed before 5.0 so the compiler changed his behaviour with respect to overflow. If they changed this it is suerely to fix a bug. I look for the reason why it was changed so we can test with nixpkgs ocaml5. So if we undone the fix at least we are aware.
