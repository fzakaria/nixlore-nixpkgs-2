From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmtp: 1.1.18 -> 1.1.19
Date: Sun, 26 Dec 2021 23:08:13 +0000
Message-ID: <144290.rc775293296@nixpkgs.nixlore.dev>
In-Reply-To: <144290.rc775266642@nixpkgs.nixlore.dev>
References: <144290@nixpkgs.nixlore.dev> <144290.rc775266642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144290#discussion_r775293296
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmtp/default.nix b/pkgs/development/libraries/libmtp/default.nix
> @@ -24,30 +31,26 @@ stdenv.mkDerivation rec {
> [...]
> +  propagatedBuildInputs = [ libusb1 ];
> +
> +  preConfigure = "./autogen.sh";
>  
> -  preConfigure = ''
> -    ./autogen.sh
> -  '';
> +  configureFlags = [ "--with-udev=${placeholder "out"}/lib/udev" ];

Addressed in #152289, nice catch!
