From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 01 Feb 2021 14:08:22 +0000
Message-ID: <111551.rc567851179@nixpkgs.nixlore.dev>
In-Reply-To: <111551.rc567845550@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev> <111551.rc567845550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#discussion_r567851179
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -251,11 +251,10 @@ in
>  
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
> -        # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "modesetting" ];
> +        default = [ "amdgpu" "radeon" "nouveau" "modesetting" "fbdev" ];

Also important to note that using `vesa` requires an 8086 emulator running as root which prevents fixing https://github.com/NixOS/nixpkgs/issues/43984. https://lists.fedoraproject.org/archives/list/devel@lists.fedoraproject.org/thread/ESCVBW4KTXIAI4LZSDHC3IURXJW36DMW/
