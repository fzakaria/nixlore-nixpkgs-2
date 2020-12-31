From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 16:35:54 +0000
Message-ID: <108022.rc550539821@nixpkgs.nixlore.dev>
In-Reply-To: <108022.rc550497544@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.rc550497544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550539821
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dale/default.nix b/pkgs/development/compilers/dale/default.nix
> @@ -21,9 +21,8 @@ in stdenv.mkDerivation {
>      sha256 = "0v4ajrzrqvf279kd7wsd9flrpsav57lzxlwwimk9vnfwh7xpzf9v";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ cmake libffi llvm_6 ]
> -             ++ stdenv.lib.optional doCheck perl;
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ libffi llvm_6 ] ++ stdenv.lib.optional doCheck perl;

Fixed.
