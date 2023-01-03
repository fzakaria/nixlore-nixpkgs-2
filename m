From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.droidcam-obs: init at 1.6.1
Date: Tue, 03 Jan 2023 19:49:08 +0000
Message-ID: <201295.rc1060905637@nixpkgs.nixlore.dev>
In-Reply-To: <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
References: <201295@nixpkgs.nixlore.dev> <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201295#discussion_r1060905637
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    obs-studio
> +    ffmpeg
> +  ];
> +
> +  makeFlags = [
> +    "ALLOW_STATIC=no"
> +    "JPEG_DIR=${libjpeg.dev}"
> +    "JPEG_LIB=${libjpeg.out}/lib"

```suggestion
    "JPEG_DIR=${lib.getDev libjpeg}"
    "JPEG_LIB=${lib.getLib libjpeg}/lib"
```
lib.getDev automatically falls back to the `out` output if the `dev` one does not exist. Same for lib.getLib.
