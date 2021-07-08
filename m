From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Thu, 08 Jul 2021 21:01:53 +0000
Message-ID: <121881.rc666516233@nixpkgs.nixlore.dev>
In-Reply-To: <121881.rc632927050@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.rc632927050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r666516233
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

If somebody actually reads the build logs there is likely something they are looking for. I prefer verbosity over silent command execution in that case.

The hidden information is not terribly important in this case though, so this is not a blocker for merge.
