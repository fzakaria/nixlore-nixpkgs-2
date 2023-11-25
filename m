From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 25 Nov 2023 22:48:41 +0000
Message-ID: <258292.rc1405252432@nixpkgs.nixlore.dev>
In-Reply-To: <258292.rc1398211914@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.rc1398211914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1405252432
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/lib/udev/rules.d
>      cp dist/linux64/50-oryx.rules $out/lib/udev/rules.d/
>      cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
> +    echo '# Voyager' >> $out/lib/udev/rules.d/50-wally.rules
> +    echo 'SUBSYSTEMS=="usb", ATTRS{idVendor}=="3297", MODE:="0666", SYMLINK+="ignition_dfu"' >> $out/lib/udev/rules.d/50-wally.rules

@gerpiet When I use `TAG+="uaccess"` training works but flashing does not not. When using `MODE...` both training and flashing work. Tested using google chrome.
