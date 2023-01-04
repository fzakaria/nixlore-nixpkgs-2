From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.droidcam-obs: init at 1.6.1
Date: Wed, 04 Jan 2023 15:25:18 +0000
Message-ID: <201295.rc1061599131@nixpkgs.nixlore.dev>
In-Reply-To: <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
References: <201295@nixpkgs.nixlore.dev> <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201295#discussion_r1061599131
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  makeFlags = [
> +    "ALLOW_STATIC=no"
> +    "JPEG_DIR=${lib.getDev libjpeg}"
> +    "JPEG_LIB=${lib.getLib libjpeg}/lib"
> +    "IMOBILEDEV_DIR=${libimobiledevice}"
> +  ];
> +
> +  installPhase = ''

add `runHook preInstall` at the beginning, and `runHook postInstall` at the end.
