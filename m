From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak qt5.full, add qt3d, qtgamepad, qtremoteobjects
Date: Fri, 06 Nov 2020 16:54:57 +0000
Message-ID: <102490.rc518879115@nixpkgs.nixlore.dev>
In-Reply-To: <102490@nixpkgs.nixlore.dev>
References: <102490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102490#discussion_r518879115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5332,7 +5332,11 @@ in {
> [...]
>      `propagatedBuildInputs` may cause collisions.
>    */
> -  pyqt5_with_qtwebkit = self.pyqt5.override { withWebKit = true; };
> +  pyqt5_with_qtwebkit =
> +    pkgs.libsForQt514.callPackage ../development/python-modules/pyqt/5.x.nix {
> +      pythonPackages = self;
> +      withWebKit = true;
> +    };

cc @FRidh
