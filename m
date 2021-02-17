From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Wed, 17 Feb 2021 20:18:39 +0000
Message-ID: <100078.rc577915863@nixpkgs.nixlore.dev>
In-Reply-To: <100078.rc568797509@nixpkgs.nixlore.dev>
References: <100078@nixpkgs.nixlore.dev> <100078.rc568797509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078#discussion_r577915863
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -53,6 +55,13 @@ stdenv.mkDerivation rec {
>      ./fix-bash-completion.patch
>    ];
>  
> +  postPatch = if kbdcompSupport then ''
> +    sed -i util/grub-kbdcomp.in -e 's@\bckbcomp\b@${ckbcomp}/bin/ckbcomp@'
> +  '' else ''
> +    echo '#! ${stdenv.shell}' > util/grub-kbdcomp.in

Fyi @mdevlamynck it's as easy as e.g. `pkgsCross.aarch64-multiplatform.grub2`. And if you don't have a non-x86 machine for testing you can "cross-compile" to 32-bit and test locally with `pkgsCross.gnu32` :)
