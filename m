From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 01:49:52 +0000
Message-ID: <144955.rc744189830@nixpkgs.nixlore.dev>
In-Reply-To: <144955.patch.45ca602e52bb@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev> <144955.patch.45ca602e52bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744189830
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pur/default.nix b/pkgs/development/python-modules/pur/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      click = self.callPackage ../../../development/python-modules/click/7.nix { };
> +    };
> +  };
> +in
> +with py.pkgs;

The other usages of this approach on `master` are fine because they're apps (not Python modules). However we probably can't use the same approach here since this is causing `python38Packages.pur` to be build with Python 3.9.
