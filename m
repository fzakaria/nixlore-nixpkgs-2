From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Mon, 22 Apr 2024 11:43:50 +0000
Message-ID: <241539.c2069183559@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-2069183559
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFYI: Today I came to this issue on a search for a solution to this error:

`error: a 'i686-linux' with features {} is required to build '/nix/store/ny3sw0yhdjx31a58qnapbs6l5czp48pl-nvidia-vaapi-driver-0.0.11.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}`

Adding `hardware.opengl.extraPackages32 = pkgs.lib.mkForce [ pkgs.linuxPackages_latest.nvidia_x11.lib32 ];` to my flake *solved* the (strange) error (message).
