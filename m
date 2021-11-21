From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdpr: fix build on darwin
Date: Sun, 21 Nov 2021 03:57:47 +0000
Message-ID: <146827.rc753743562@nixpkgs.nixlore.dev>
In-Reply-To: <146827.rc753742758@nixpkgs.nixlore.dev>
References: <146827@nixpkgs.nixlore.dev> <146827.rc753742758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146827#discussion_r753743562
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cdpr/default.nix b/pkgs/tools/networking/cdpr/default.nix
> @@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1idyvyafkk0ifcbi7mc65b60qia6hpsdb6s66j4ggqp7if6vblrj";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace Makefile --replace 'gcc' '"$$CC"'

It's a way to access an env variable inside a makefile. If that raises an eyebrow, an alternative could be `substituteInPlace Makefile --replace 'gcc' '${stdenv.cc.targetPrefix}cc'`, which should evaluate to the same thing.
