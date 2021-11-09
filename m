From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: add darwin support
Date: Tue, 09 Nov 2021 21:29:36 +0000
Message-ID: <143065.rc746061232@nixpkgs.nixlore.dev>
In-Reply-To: <143065.patch.d7575472f53f@nixpkgs.nixlore.dev>
References: <143065@nixpkgs.nixlore.dev> <143065.patch.d7575472f53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143065#discussion_r746061232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -3,114 +3,142 @@
> [...]
> -    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" gitkraken
> -
> -    for file in $(find . -type f \( -name \*.node -o -name gitkraken -o -name \*.so\* \) ); do
> -      patchelf --set-rpath ${libPath}:$out/share/gitkraken $file || true
> -    done
> -    popd
> -  '';
> +  src = srcs.${stdenv.hostPlatform.system};

This is missing a throw unsupported platform.
