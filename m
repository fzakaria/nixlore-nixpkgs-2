From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: add password list to output
Date: Sat, 20 Feb 2021 22:07:11 +0000
Message-ID: <113798.rc579715394@nixpkgs.nixlore.dev>
In-Reply-To: <113798.patch.4f1e0c7ec06b@nixpkgs.nixlore.dev>
References: <113798@nixpkgs.nixlore.dev> <113798.patch.4f1e0c7ec06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113798#discussion_r579715394
X-GitHub-Login: SuperSandro2000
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

You are sure this should go under bin? Isn't share or var more appropriate?
