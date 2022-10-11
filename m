From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: fix build on aarch64-darwin
Date: Tue, 11 Oct 2022 12:13:47 +0000
Message-ID: <195517.rc992246858@nixpkgs.nixlore.dev>
In-Reply-To: <195517.patch.f6dc0eefb96c@nixpkgs.nixlore.dev>
References: <195517@nixpkgs.nixlore.dev> <195517.patch.f6dc0eefb96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195517#discussion_r992246858
X-GitHub-Login: bjornfor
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

Hm, there's several logical changes going on here, I think. What is the part that's fixing the build for aarrch64-darwin? And what is "nice to have"? (Can you split logical changes like that into separate commits?)

Or, if everything is one logical change, perhaps you could write a sentence in the commit message (body) about how this fixes things?
