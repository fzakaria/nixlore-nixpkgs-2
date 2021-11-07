From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 01:51:06 +0000
Message-ID: <144955.rc744189944@nixpkgs.nixlore.dev>
In-Reply-To: <144955.rc744189830@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev> <144955.rc744189830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744189944
X-GitHub-Login: r-burns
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

Yeah, I think you're right. If I get rid of the override part here and just do click = callpackage ... directly, the python38 package seems to be correct.
