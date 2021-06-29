From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: enable metrics & systemd support
Date: Tue, 29 Jun 2021 22:30:35 +0000
Message-ID: <128629.rc661006294@nixpkgs.nixlore.dev>
In-Reply-To: <128629.patch.f4e3ccdbb2cc@nixpkgs.nixlore.dev>
References: <128629@nixpkgs.nixlore.dev> <128629.patch.f4e3ccdbb2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128629#discussion_r661006294
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -13,11 +13,17 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake flex bison ];
>  
> +  buildInputs = [ systemd ];

This package seems to have some basic darwin support (and `platforms.unix`), so I assume that `systemd` should only be a build-input for `stdenv.isLinux`?
