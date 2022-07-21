From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: update substituteInPlace to restore cross
Date: Thu, 21 Jul 2022 06:22:19 +0000
Message-ID: <182292.rc926294584@nixpkgs.nixlore.dev>
In-Reply-To: <182292.patch.229ecd4bbc6f@nixpkgs.nixlore.dev>
References: <182292@nixpkgs.nixlore.dev> <182292.patch.229ecd4bbc6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182292#discussion_r926294584
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -211,8 +211,8 @@ stdenv.mkDerivation {
>      substituteInPlace src/basic/path-util.h --replace "@defaultPathNormal@" "${placeholder "out"}/bin/"
>      substituteInPlace src/boot/efi/meson.build \
>        --replace \
> -      "find_program('objcopy'" \
> -      "find_program('${stdenv.cc.bintools.targetPrefix}objcopy'"
> +      "run_command(cc.cmd_array(), '-print-prog-name=objcopy', check: true).stdout().strip()" \

I wonder if we can make our cc wrapper return the right objcopy when this call is done. How does a compiler now this usually?
