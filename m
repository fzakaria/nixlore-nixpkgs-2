From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Sun, 14 Feb 2021 08:19:14 +0000
Message-ID: <113093.rc575772415@nixpkgs.nixlore.dev>
In-Reply-To: <113093.rc575771673@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev> <113093.rc575771673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#discussion_r575772415
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "mbp2018-bridge-drv";
> +    rev = "0.01";
> +    sha256 = "0ac2l51ybfrvg8m36x67rsvgjqs1vwp7c89ssvbjkrcq3y4qdb53";
> +  };
> +
> +  buildPhase = ''
> +    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
> +      M=$(pwd) modules

wont hurt to add it, but maybe it's already declared with the kernel module wrapper, not sure. Either way, adding it...
