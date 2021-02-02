From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Tue, 02 Feb 2021 17:35:32 +0000
Message-ID: <100078.rc568797509@nixpkgs.nixlore.dev>
In-Reply-To: <100078.patch.b3792f925a6d@nixpkgs.nixlore.dev>
References: <100078@nixpkgs.nixlore.dev> <100078.patch.b3792f925a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078#discussion_r568797509
X-GitHub-Login: jtojnar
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

Also you might need `runtimeShell` or something, to work properly with cross-compilation. cc @lopsided98
