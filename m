From: "gerpiet" <gerpiet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sat, 18 Nov 2023 13:43:30 +0000
Message-ID: <258292.rc1398211914@nixpkgs.nixlore.dev>
In-Reply-To: <258292.patch.9d5d8af186d1@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.patch.9d5d8af186d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1398211914
X-GitHub-Login: gerpiet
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

If you do `cat /etc/udev/rules.d/50-wally.rules` you'll see that the output is a bit different  from the documentation you are referring to. Specifically, `MODE:="0666"` becomes `TAG+="uaccess"`.
That is because the documentation doesn't incorporate the [latest](https://github.com/zsa/wally/commit/d9da6cd4a3f60dc4e6da20618019490632e15acb) changes to the rules. I think it is for security reasons that they do that, but I am by no means an expert. I also haven't tested those changes to my board. I don't really know how to do so, but I'm willing to do that if you point me in the right direction.
