From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Wed, 29 Sep 2021 20:24:51 +0000
Message-ID: <139354.rc718857745@nixpkgs.nixlore.dev>
In-Reply-To: <139354.rc718305450@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev> <139354.rc718305450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#discussion_r718857745
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -284,6 +284,10 @@ in
>        source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
>      };
>  
> +    # 'nvidia_x11' installs it's files to /run/opengl-driver/...
> +    environment.etc."egl/egl_external_platform.d".source =
> +      "/run/opengl-driver/share/egl/egl_external_platform.d/";

Doesn't seem like the env var way works anyways. I would expect

`
env __EGL_EXTERNAL_PLATFORM_CONFIG_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/nvidia_wayland.json chromium -enable-features=UseOzonePlatform -ozone-platform=wayland
`

to work without this PR, but it shows as using swiftshader instead of nvidia. Same result with `__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS`.
