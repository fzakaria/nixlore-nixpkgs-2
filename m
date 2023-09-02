From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: add sox as dependency
Date: Sat, 02 Sep 2023 15:11:37 +0000
Message-ID: <252931.rc1313863513@nixpkgs.nixlore.dev>
In-Reply-To: <252931.patch.d51aa069bed0@nixpkgs.nixlore.dev>
References: <252931@nixpkgs.nixlore.dev> <252931.patch.d51aa069bed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252931#discussion_r1313863513
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/multimon-ng/default.nix b/pkgs/applications/radio/multimon-ng/default.nix
> @@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals stdenv.isLinux [ libpulseaudio libX11 ];
>  
> +  propagatedBuildInputs = [ sox ];

Wouldn't it make more sense to wrap the binary and provide sox in the path?
This solution only works in `nix-shell`, but not when provided through the system environment or home manger.
