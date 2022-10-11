From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: fix build on aarch64-darwin
Date: Tue, 11 Oct 2022 12:17:42 +0000
Message-ID: <195517.rc992250656@nixpkgs.nixlore.dev>
In-Reply-To: <195517.rc992246858@nixpkgs.nixlore.dev>
References: <195517@nixpkgs.nixlore.dev> <195517.rc992246858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195517#discussion_r992250656
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -9,16 +9,22 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ bison flex libusb-compat-0_1 libelf libftdi1 readline ]
> +  buildInputs = [ libusb-compat-0_1 libelf libftdi1 readline ]
>      ++ lib.optionals docSupport [ texLive texinfo texi2html ];
>  
> +  cmakeFlags = lib.optionals docSupport [
> +    "-DBUILD_DOC=ON"
> +  ];
> +

There's nothing else than switching to CMake, so I modified the commit message to this.
