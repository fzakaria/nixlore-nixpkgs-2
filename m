From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-compilation
Date: Wed, 17 Feb 2021 20:05:54 +0000
Message-ID: <112857.rc577908514@nixpkgs.nixlore.dev>
In-Reply-To: <112857.rc577904233@nixpkgs.nixlore.dev>
References: <112857@nixpkgs.nixlore.dev> <112857.rc577904233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112857#discussion_r577908514
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -110,6 +116,14 @@ stdenv.mkDerivation rec {
>      sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
>    '';
>  
> +  passthru.tests = {

Ok I can remove this. Can you explain why these would block cross-compiling? Obviously my whole motivation here is cross-compilation so I don't want to harm that :)
