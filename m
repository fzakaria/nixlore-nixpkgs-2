From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Sat, 15 May 2021 10:20:45 +0000
Message-ID: <121881.rc632927050@nixpkgs.nixlore.dev>
In-Reply-To: <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r632927050
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kinect-audio-setup/default.nix b/pkgs/os-specific/linux/kinect-audio-setup/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/libexec/ $out/lib/firmware $out/lib/udev/rules.d
> +
> +    install -Dm755 kinect_upload_fw/kinect_upload_fw $out/libexec/
> +
> +    7z e -y -r "${FIRMWARE}" "UACFirmware.*" >/dev/null

Please use the long version of the flags to improve readability. The same could apply to other commands in the script, but its less important there because the tools and flags are more "standard". Is there a reason to pipe stdout to `/dev/null`?
