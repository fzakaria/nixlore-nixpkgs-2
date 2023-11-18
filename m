From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 18 Nov 2023 21:44:05 +0000
Message-ID: <258292.rc1398275698@nixpkgs.nixlore.dev>
In-Reply-To: <258292.rc1398211914@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.rc1398211914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1398275698
X-GitHub-Login: Shawn8901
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

The error code is saying that also. It's not complaining about permission or so, but says that the device in DFU mode has an unexpected product and vendor Id. https://github.com/zsa/wally-cli/blob/b0fafe52cc7fb9d55f2b968d4548c99917c7325c/usb.go#L16 that's where they are from in wally-cli.
