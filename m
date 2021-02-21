From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: add password list to output
Date: Sun, 21 Feb 2021 00:16:31 +0000
Message-ID: <113798.rc579727285@nixpkgs.nixlore.dev>
In-Reply-To: <113798.rc579715394@nixpkgs.nixlore.dev>
References: <113798@nixpkgs.nixlore.dev> <113798.rc579715394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113798#discussion_r579727285
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mysqltuner/default.nix b/pkgs/tools/misc/mysqltuner/default.nix
> @@ -14,14 +14,19 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    install -m0755 mysqltuner.pl $out/bin/mysqltuner
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    install -Dm 0755 mysqltuner.pl "$out/bin/mysqltuner"
> +    install -Dm 0644 basic_passwords.txt "$out/bin/basic_passwords.txt"

@SCOTT-HAMILTON are you sure a path is needed? Ubuntu seem not to have any.

https://salsa.debian.org/debian/mysqltuner/-/commit/59f7d66b65c87c8ff84be96e9e994b931d508ba2

if a patch is needed, it would be best to change it upstream
