From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Mon, 06 Mar 2023 19:54:37 +0000
Message-ID: <219421.rc1126962152@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1126767110@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1126767110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1126962152
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -546,6 +548,7 @@ in
>          ++  [ /*propagated from .dev*/ linuxHeaders
>              binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
>            ]
> +          ++ lib.optionals (localSystem.libc == "musl") [ fortify-headers ]
>            ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")

I suspect not because `stdenv` is probably not even the _target_ stdenv here, rather the previous stage's stdenv.
