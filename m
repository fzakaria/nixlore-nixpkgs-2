From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Sat, 26 Jun 2021 22:55:57 +0000
Message-ID: <121881.rc659235092@nixpkgs.nixlore.dev>
In-Reply-To: <121881.rc632927050@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.rc632927050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r659235092
X-GitHub-Login: berbiche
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

The output is piped to `/dev/null` to reduce verbosity.

7zip does not have long flags unfortunately so I added a comment above the command that explains the flags.

7zip is used because it supports extracting MSI/CAB files.
