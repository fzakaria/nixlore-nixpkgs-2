From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Tue, 02 Feb 2021 17:30:25 +0000
Message-ID: <100078.rc568793985@nixpkgs.nixlore.dev>
In-Reply-To: <100078.rc568774812@nixpkgs.nixlore.dev>
References: <100078@nixpkgs.nixlore.dev> <100078.rc568774812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078#discussion_r568793985
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -53,6 +55,13 @@ stdenv.mkDerivation rec {
>      ./fix-bash-completion.patch
>    ];
>  
> +  patchPhase = if kbdcompSupport then ''

Updated to use `postPatch` and tested. Thanks for reviewing this :)
