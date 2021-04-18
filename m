From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_efi: fix cross-compilation
Date: Sun, 18 Apr 2021 08:51:33 +0000
Message-ID: <119711.rc615366033@nixpkgs.nixlore.dev>
In-Reply-To: <119711.patch.4df002c43283@nixpkgs.nixlore.dev>
References: <119711@nixpkgs.nixlore.dev> <119711.patch.4df002c43283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119711#discussion_r615366033
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
>      echo 'echo "Compile grub2 with { kbdcompSupport = true; } to enable support for this command."' >> util/grub-kbdcomp.in
>    '';
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

Does just `cc` or `stdenv.cc`  not work here?
