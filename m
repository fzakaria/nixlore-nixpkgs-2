From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Fri, 07 May 2021 15:27:47 +0000
Message-ID: <121881.rc628310472@nixpkgs.nixlore.dev>
In-Reply-To: <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r628310472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kinect-audio-setup/default.nix b/pkgs/os-specific/linux/kinect-audio-setup/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "LOADER_PATH=$(out)/libexec/kinect_upload_fw"
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C kinect_upload_fw kinect_upload_fw
> +    runHook postBuild
> +  '';

```suggestion
  makeFlags = [ "-C kinect_upload_fw kinect_upload_fw" ];
```
