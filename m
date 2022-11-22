From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: build pgtk variant with full image support
Date: Tue, 22 Nov 2022 05:36:22 +0000
Message-ID: <201182.rc1028856597@nixpkgs.nixlore.dev>
In-Reply-To: <201182.patch.b42d97f572ed@nixpkgs.nixlore.dev>
References: <201182@nixpkgs.nixlore.dev> <201182.patch.b42d97f572ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201182#discussion_r1028856597
X-GitHub-Login: Atemu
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

This is a sensible change I think but is it important for image support?
