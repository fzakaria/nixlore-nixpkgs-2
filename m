From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: fix gstreamer for 32 bit
Date: Sun, 25 Dec 2022 18:43:16 +0000
Message-ID: <207687.rc1056986637@nixpkgs.nixlore.dev>
In-Reply-To: <207687.patch.045320402e04@nixpkgs.nixlore.dev>
References: <207687@nixpkgs.nixlore.dev> <207687.patch.045320402e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207687#discussion_r1056986637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -94,7 +94,10 @@ let fhsEnv = {
>      # Remove if merged https://github.com/bottlesdevs/Bottles/pull/2415
>      export BOTTLES_USE_SYSTEM_GSTREAMER=1
>      # Dirty hack, may be related with https://github.com/NixOS/nixpkgs/issues/148007
> -    export GST_PLUGIN_PATH=${ lib.makeSearchPath "lib/gstreamer-1.0" (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ]) }
> +    export GST_PLUGIN_PATH=${ lib.makeSearchPath "lib/gstreamer-1.0" (
> +      with pkgs.gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ] ++
> +      (with pkgs.pkgsi686Linux.gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ])

```suggestion
      with gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ]
      ++ (with pkgsi686Linux.gst_all_1; [ gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ])
```
