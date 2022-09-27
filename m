From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Tue, 27 Sep 2022 13:53:32 +0000
Message-ID: <181764.rc981278563@nixpkgs.nixlore.dev>
In-Reply-To: <181764.rc981267615@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.rc981267615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r981278563
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -48,6 +51,8 @@ stdenv.mkDerivation rec {
>      "CC=${stdenv.cc.targetPrefix}cc"
>    ];
>  
> +  NIX_LDFLAGS = "-lcrypt";

I've noticed that lots of build configuration scripts detect libcrypt very sloppily or not at all. I've also needed to add NIX_* at some places but sometimes a patch will also do. This was the weirdest one: https://github.com/NixOS/nixpkgs/pull/181764/commits/096f0e1d73c80fbc878c99d16a5445d6c95b1252
