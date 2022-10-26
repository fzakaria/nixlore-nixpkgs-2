From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mepo: 0.4.2 -> 1.1, init module
Date: Wed, 26 Oct 2022 20:54:06 +0000
Message-ID: <197275.rc1006177882@nixpkgs.nixlore.dev>
In-Reply-To: <197275.patch.e6b777307252@nixpkgs.nixlore.dev>
References: <197275@nixpkgs.nixlore.dev> <197275.patch.e6b777307252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197275#discussion_r1006177882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -54,30 +53,35 @@ in stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      zig build -Drelease-safe=true -Dcpu=baseline --prefix $out install
> +    install -d $out/share/man/man1
> +    $out/bin/mepo -docman > $out/share/man/man1/mepo.1

Ideally we would use installManPage here but then we would still need to write the file to somewhere and wouldn't gain much.
