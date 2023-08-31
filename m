From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Thu, 31 Aug 2023 14:42:00 +0000
Message-ID: <247042.rc1311742370@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1306553895@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1306553895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1311742370
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  INSTALL_MOD_PATH = placeholder "out";
> +
> +  nativeBuildInputs =  kernel.moduleBuildDependencies;
> +
> +  setSourceRoot = ''
> +    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}/other/x86_64/desktopvideo-${version}-x86_64.tar.gz
> +    sourceRoot=$NIX_BUILD_TOP/desktopvideo-${version}-x86_64/usr/src
> +  '';

Where would you put it? It needs to be done before the source root is set.
