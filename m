From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 02:00:17 +0000
Message-ID: <217402.rc1113748326@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113734893@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113734893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113748326
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "xborder";
> +    rev = "d840ed649e92b7ad399cdb1a30aeca7d09f2c08f";
> +    sha256 = "sha256-Q2WWXekUL/OOr/OBqJOZbAHaWURbP+coBVp206uPSNY=";
> +  };
> +  buildInputs = [ libwnck gtk3 libnotify ];
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
> +  propagatedBuildInputs = [ pycairo requests pygobject3 ];
> +  preBuild = ''

You mean `preBuild` should be `postPhase`? It doesn't build with `postPhase` because `setup.py` needs to be created before building, otherwise `buildPythonPackage` fails.
