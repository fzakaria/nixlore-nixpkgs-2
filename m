From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: build pgtk variant with full image support
Date: Tue, 22 Nov 2022 07:10:24 +0000
Message-ID: <201182.rc1028945077@nixpkgs.nixlore.dev>
In-Reply-To: <201182.rc1028856597@nixpkgs.nixlore.dev>
References: <201182@nixpkgs.nixlore.dev> <201182.rc1028856597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201182#discussion_r1028945077
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -178,6 +179,8 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
>        then [ "--disable-ns-self-contained" ]
>      else if withX
>        then [ "--with-x-toolkit=${toolkit}" "--with-xft" "--with-cairo" ]
> +    else if withPgtk
> +      then [ "--with-pgtk" "--with-cairo" ]

Just to be clear the rest of the change is to avoid the final `else` that's meant for pure terminal Emacs and will add `--with-png=no --with-jpeg=no` and so on.
