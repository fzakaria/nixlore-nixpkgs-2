From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: Fix the cross compilation
Date: Fri, 19 Jun 2020 20:20:26 +0000
Message-ID: <91109.rc443028134@nixpkgs.nixlore.dev>
In-Reply-To: <91109.patch.58302584d931@nixpkgs.nixlore.dev>
References: <91109@nixpkgs.nixlore.dev> <91109.patch.58302584d931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91109#discussion_r443028134
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcache-tools/default.nix b/pkgs/tools/filesystems/bcache-tools/default.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
>      sed -e "/INSTALL.*initramfs\/hook/d" \
>          -e "/INSTALL.*initcpio\/install/d" \
>          -e "/INSTALL.*dracut\/module-setup.sh/d" \
> +        -e "s/pkg-config/${stdenv.cc.targetPrefix}pkg-config/" \

i think you can also use `$PKG_CONFIG` and the stdenv will set it correctly, for all cases
