From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 20:13:23 +0000
Message-ID: <102378.rc515666367@nixpkgs.nixlore.dev>
In-Reply-To: <102378.rc515662022@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.rc515662022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515666367
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -8,52 +9,70 @@
> [...]
> -    sha256 = "0srjr2qgxfs69p65d9vvdib2lc142x10w8afbbdrqs7dhi46yn9r";
> +    sha256 = "sRPa4wNyjDmGdF1gTOgLS0pnrdyZwkkH4/9UCdh/R9Q=";
>    };
>  
> -  buildInputs = [ pkgs.subversion pkgs.apr pkgs.aprutil pkgs.expat pkgs.neon pkgs.openssl ]
> -    ++ (if stdenv.isLinux then [pkgs.e2fsprogs] else []);
> +  buildInputs = with pkgs; [ bash subversion apr aprutil expat neon openssl ]
> +    ++ (if stdenv.isLinux then [ pkgs.e2fsprogs ] else []);

It was written that way, I'll check if I can improve it
