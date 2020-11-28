From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 02:54:02 +0000
Message-ID: <105195.rc531825808@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r531825808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    chmod -R +w /build/source
> +    cd /build/source/src/
> +    find ./ -type f -iname "*.sh" -exec chmod +x {} \;
> +    patchShebangs ./
> +
> +    # Compile C# sources
> +    cd /build/source
> +    xbuild /verbosity:minimal /p:Configuration="Release" /p:Platform="$arch" src/eddie2.linux.sln

This is only available on Darwin.
