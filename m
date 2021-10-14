From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/append-initrd-secrets: fix shebang
Date: Thu, 14 Oct 2021 18:54:29 +0000
Message-ID: <135556.rc729256913@nixpkgs.nixlore.dev>
In-Reply-To: <135556.patch.7771637e9fca@nixpkgs.nixlore.dev>
References: <135556@nixpkgs.nixlore.dev> <135556.patch.7771637e9fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135556#discussion_r729256913
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -347,7 +347,7 @@ let
>        compressorExe = initialRamdisk.compressorExecutableFunction pkgs;
>      in pkgs.writeScriptBin "append-initrd-secrets"
>        ''
> -        #!${pkgs.bash}/bin/bash -e

`#!${pkgs.bash}/bin/bash -e`
gets replaced to 
`#!/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/bash -e` 
when the script is written

so this shouldn't have been the cause of issues
