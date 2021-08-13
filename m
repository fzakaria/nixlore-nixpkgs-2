From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sieve-connect:_Don=E2=80=99t_manually_gzip_manp?= =?utf-8?q?age?=
Date: Fri, 13 Aug 2021 08:09:19 +0000
Message-ID: <133605.rc688327392@nixpkgs.nixlore.dev>
In-Reply-To: <133605.rc688075788@nixpkgs.nixlore.dev>
References: <133605@nixpkgs.nixlore.dev> <133605.rc688075788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133605#discussion_r688327392
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin $out/share/man/man1
>      install -m 755 sieve-connect $out/bin
> -    gzip -c sieve-connect.1 > $out/share/man/man1/sieve-connect.1.gz
> +    install -m 644 sieve-connect.1 $out/share/man/man1

Replacing one line with three? Sure :-)
https://github.com/NixOS/nixpkgs/pull/133717
