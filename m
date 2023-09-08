From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Fri, 08 Sep 2023 16:29:24 +0000
Message-ID: <247042.rc1320083882@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1320027070@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1320027070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1320083882
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +  INSTALL_MOD_PATH = placeholder "out";
> +
> +  nativeBuildInputs =  kernel.moduleBuildDependencies;
> +
> +  setSourceRoot = ''
> +    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}/other/x86_64/desktopvideo-${version}-x86_64.tar.gz
> +    sourceRoot=$NIX_BUILD_TOP/desktopvideo-${version}-x86_64/usr/src

Actually, since we cannot template the download URL, this would be a major pain to do. While Blackmagic has started to offer ARM64 builds, they are exposed under a different download; which requires changing the referer and download URL as well.
