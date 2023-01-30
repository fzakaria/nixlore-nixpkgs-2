From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: support cross-compile for armv7l and aarch64
Date: Mon, 30 Jan 2023 21:45:26 +0000
Message-ID: <213609.rc1091196149@nixpkgs.nixlore.dev>
In-Reply-To: <213609.rc1091018349@nixpkgs.nixlore.dev>
References: <213609@nixpkgs.nixlore.dev> <213609.rc1091018349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213609#discussion_r1091196149
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -22,8 +24,9 @@ stdenv.mkDerivation rec {
>    ];
>  
>    enableParallelBuilding = true;
> +  depsBuildBuild = [ protobufc buildPackages.stdenv.cc libpaper asciidoc xmlto ];
>    nativeBuildInputs = [ pkg-config docbook_xsl which makeWrapper docbook_xml_dtd_45 python3 python3.pkgs.wrapPython perl ];

> asciidoc and xmlto should be in nativeBuildInputs
>
> libpaper should be in nativeBuildInputs with a comment that its for paperconf

Right. I think I've figured out the various dependency specifications for cross compilation now. This was the result of some experimentation which apparently happened to work (presumably because what these tools generate is arch-independent by definition).

> whats buildPackages.stdenv.cc needed for

Without knowing too much about the specific build process of `criu` itself, it does invoke `HOSTCC` which fails if an appropriate compiler is not present. I assume it uses it for code generation during build? This is added as per the Nixpkgs manual for when a derivation needs to build binaries for the host platform.
