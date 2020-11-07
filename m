From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.42.2 -> 5.44.0
Date: Sat, 07 Nov 2020 02:45:57 +0000
Message-ID: <102861.rc519085468@nixpkgs.nixlore.dev>
In-Reply-To: <102861.rc518995887@nixpkgs.nixlore.dev>
References: <102861@nixpkgs.nixlore.dev> <102861.rc518995887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102861#discussion_r519085468
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -16,14 +16,20 @@ stdenv.mkDerivation ({
> [...]
> +
>    buildInputs = stdenv.lib.filter (x: x != null) [
>      sbcl ecl texinfo perl python makeWrapper
>      gnuplot   # required in the test suite
>    ];
>  
> +  postPatch = ''
> +    sed -e 's|/usr/bin/env perl|${perl}/bin/perl|' -i doc/info/Makefile.am

I didn't know this idiom; thank you for your review! I will revise.
