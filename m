From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Mon, 12 Jul 2021 13:00:22 +0000
Message-ID: <121881.rc667909187@nixpkgs.nixlore.dev>
In-Reply-To: <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r667909187
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kinect-audio-setup/default.nix b/pkgs/os-specific/linux/kinect-audio-setup/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    mkdir -p $out/libexec/ $out/lib/firmware $out/lib/udev/rules.d
> +
> +    install -Dm755 kinect_upload_fw/kinect_upload_fw $out/libexec/
> +
> +    # 7z extract "assume yes on all queries" "only extract/keep files/directories matching UACFIRMWARE.* recursively"
> +    7z e -y -r "${FIRMWARE}" "UACFirmware.*" >/dev/null
> +    # The filename is bound to change with the Firmware SDK
> +    mv UACFirmware.C9C6E852_35A3_41DC_A57D_BDDEB43DFD04 $out/lib/firmware/UACFirmware

Is there a reason we cannot use `UACFirmware.*` to be compatible with other versions?
