From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: init at 4.3.1
Date: Wed, 09 Mar 2022 15:39:44 +0000
Message-ID: <101689.rc822788942@nixpkgs.nixlore.dev>
In-Reply-To: <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev> <101689.patch.c5b405851c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689#discussion_r822788942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  multiPkgs = null; # no 32bit needed
> +  extraPkgs = pkgs:
> +    appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ (with pkgs; [ libdbusmenu ]);
> +
> +  extraInstallCommands = ''
> +    mkdir "$out/share"
> +    ln -s "${desktopItem}/share/applications" "$out/share/"

Can we use copyDeskopItems here?
