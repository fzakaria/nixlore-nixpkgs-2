From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdpr: fix build on darwin
Date: Sun, 21 Nov 2021 03:45:25 +0000
Message-ID: <146827.rc753742758@nixpkgs.nixlore.dev>
In-Reply-To: <146827.patch.31b38fd93803@nixpkgs.nixlore.dev>
References: <146827@nixpkgs.nixlore.dev> <146827.patch.31b38fd93803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146827#discussion_r753742758
X-GitHub-Login: Artturin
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

Why $$?
