From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 17:59:40 +0000
Message-ID: <100402.rc551475158@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551475158
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -248,11 +248,10 @@ in
>  
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
> -        # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "modesetting" ];

Nouveau can't reclock modern GPUs and lacks Vulkan support. See pages [2](https://www.phoronix.com/scan.php?page=article&item=opensource-turing-3d&num=2) and [3](https://www.phoronix.com/scan.php?page=article&item=opensource-turing-3d&num=3) of [this](https://www.phoronix.com/scan.php?page=article&item=opensource-turing-3d) article. I don't see why anyone would purchase an NVIDIA GPU and want to use anything but the `nvidia` video drivers. If you cared about using libre software you would not have purchased NVIDIA in the first place.
