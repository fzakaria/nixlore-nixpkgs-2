From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.doubles: add missing MIPS linux doubles
Date: Mon, 29 May 2023 11:10:51 +0000
Message-ID: <232885.rc1209205336@nixpkgs.nixlore.dev>
In-Reply-To: <232885.rc1208675721@nixpkgs.nixlore.dev>
References: <232885@nixpkgs.nixlore.dev> <232885.rc1208675721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232885#discussion_r1209205336
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -268,5 +268,7 @@ stdenv.mkDerivation ({
>  
>      maintainers = with maintainers; [ eelco ma27 ];
>      platforms = platforms.linux;
> +
> +    broken = stdenv.hostPlatform.parsed.cpu.name == "mipsel";

Checked again, and this time it builds fine.  Not sure what happened before… I've dropped that commit.
