From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Sat, 15 May 2021 10:27:25 +0000
Message-ID: <121881.rc632927717@nixpkgs.nixlore.dev>
In-Reply-To: <121881.rc628310472@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.rc628310472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r632927717
X-GitHub-Login: timokau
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

Could you use [`buildFlags`](https://nixos.org/manual/nixpkgs/stable/#build-phase) and [`installFlags`](https://nixos.org/manual/nixpkgs/stable/#ssec-install-phase)?
