From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvme: fix cross compiling
Date: Tue, 22 Nov 2022 20:17:48 +0000
Message-ID: <202069.rc1029783361@nixpkgs.nixlore.dev>
In-Reply-To: <202069.rc1028157937@nixpkgs.nixlore.dev>
References: <202069@nixpkgs.nixlore.dev> <202069.rc1028157937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202069#discussion_r1029783361
X-GitHub-Login: Mic92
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

fixed.
