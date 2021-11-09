From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: add darwin support
Date: Tue, 09 Nov 2021 21:29:02 +0000
Message-ID: <143065.rc746060859@nixpkgs.nixlore.dev>
In-Reply-To: <143065.patch.d7575472f53f@nixpkgs.nixlore.dev>
References: <143065@nixpkgs.nixlore.dev> <143065.patch.d7575472f53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143065#discussion_r746060859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -3,114 +3,142 @@
> [...]
> +      mkdir -p $out/share/gitkraken/
> +      cp -R $src/* $out/share/gitkraken/
> +
> +      mkdir -p $out/bin
> +      ln -s $out/share/gitkraken/gitkraken $out/bin/gitkraken
> +
> +      mkdir -p $out/share/applications
> +      ln -s ${desktopItem}/share/applications/* $out/share/applications

Please use copyDekstopItem.
