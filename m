From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Thu, 31 Aug 2023 14:41:28 +0000
Message-ID: <247042.rc1311741585@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1306553253@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1306553253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1311741585
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # and desktop service, since the version of the two have to match anyways.
> +  # See pkgs/tools/video/blackmagic-desktop-video/default.nix for more.
> +  inherit (blackmagicDesktopVideo) src version;
> +
> +  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +  INSTALL_MOD_PATH = placeholder "out";
> +
> +  nativeBuildInputs =  kernel.moduleBuildDependencies;

I believe it is, i looked at some other kernel modules before I wrote this.
