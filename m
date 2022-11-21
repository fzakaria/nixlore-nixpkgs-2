From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvme: fix cross compiling
Date: Mon, 21 Nov 2022 15:06:47 +0000
Message-ID: <202069.rc1028157937@nixpkgs.nixlore.dev>
In-Reply-To: <202069.patch.1e91f3feee90@nixpkgs.nixlore.dev>
References: <202069@nixpkgs.nixlore.dev> <202069.patch.1e91f3feee90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202069#discussion_r1028157937
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
>      meson
>      ninja
>      pkg-config
> -    python3.pkgs.nose2
> +    # splicing does not work for python3.pkgs
> +    buildPackages.python3.pkgs.nose2

python3Packages is spliced so use that
