From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: fix build on darwin
Date: Thu, 20 Apr 2023 01:25:32 +0000
Message-ID: <226929.rc1171990208@nixpkgs.nixlore.dev>
In-Reply-To: <226929.rc1171929928@nixpkgs.nixlore.dev>
References: <226929@nixpkgs.nixlore.dev> <226929.rc1171929928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226929#discussion_r1171990208
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gerbv/default.nix b/pkgs/applications/science/electronics/gerbv/default.nix
> @@ -21,15 +20,19 @@ stdenv.mkDerivation {
> [...]
> -  buildInputs = [ gettext libtool cairo gtk2 ];
> +  buildInputs = [ gettext libtool cairo gtk2-x11.dev ];
>  
>    configureFlags = ["--disable-update-desktop-database"];
>  
> +  CFLAGS = [
> +    "-Wno-format-security"
> +  ];

Yep, works for me. Out of curiosity, I did some digging and I see [discussion on about phasing out NIX_CFLAGS_COMPILE](https://github.com/NixOS/nixpkgs/issues/79303). Is there a source on where I can learn about the nuance between them?
