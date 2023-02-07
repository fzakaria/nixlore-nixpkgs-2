From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Tue, 07 Feb 2023 14:46:52 +0000
Message-ID: <214929.rc1098760229@nixpkgs.nixlore.dev>
In-Reply-To: <214929.rc1098094241@nixpkgs.nixlore.dev>
References: <214929@nixpkgs.nixlore.dev> <214929.rc1098094241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929#discussion_r1098760229
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libptytty/default.nix b/pkgs/development/libraries/libptytty/default.nix
> @@ -4,6 +4,8 @@
>  , cmake
>  }:
>  
> +let isCross = stdenv.hostPlatform.system != stdenv.buildPlatform.system; in

> I actually think we need some sort of `stdenv.isCross` function. Because this isCross is always popping up in nixpkgs.

https://github.com/NixOS/nixpkgs/pull/44367
