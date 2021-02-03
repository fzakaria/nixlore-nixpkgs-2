From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Wed, 03 Feb 2021 07:54:59 +0000
Message-ID: <100078.rc569197529@nixpkgs.nixlore.dev>
In-Reply-To: <100078.rc568797509@nixpkgs.nixlore.dev>
References: <100078@nixpkgs.nixlore.dev> <100078.rc568797509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078#discussion_r569197529
X-GitHub-Login: mdevlamynck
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

Changed, I don't know how to test it with cross-compilation though.
