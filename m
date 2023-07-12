From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 14:38:55 +0000
Message-ID: <242397.rc1261281409@nixpkgs.nixlore.dev>
In-Reply-To: <242397.rc1261188647@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.rc1261188647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261281409
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +
> +    runHook postCheck
> +}
> +
> +function zigInstallPhase {
> +    runHook preInstall
> +
> +    if [ -z "${dontAddPrefix-}" ]; then

I am following the typical behavior of (autoconf-based) mkDerivation.

That being said, I have found an example in the wild (but not in Zig code): tqt3 (the fork of Qt from TDE I am working on) does not use double-dash convention. Then the `dontAddPrefix` needs to be set as true, and then a `-prefix $out` flag needs to be included manually.


Better safe than sorry.
