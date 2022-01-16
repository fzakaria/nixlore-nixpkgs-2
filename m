From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bootstrapped-build: to replace pip
Date: Sun, 16 Jan 2022 23:48:51 +0000
Message-ID: <105714.rc785554918@nixpkgs.nixlore.dev>
In-Reply-To: <105714.patch.f77e33af39d8@nixpkgs.nixlore.dev>
References: <105714@nixpkgs.nixlore.dev> <105714.patch.f77e33af39d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105714#discussion_r785554918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrapped-build/default.nix b/pkgs/development/python-modules/bootstrapped-build/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    installer
> +  ];
> +  # runtimeDeps = lib.remove python (requiredPythonModules [ build installer setuptools wheel ]);
> +  data = map (drv: lib.getAttrs ["pname" "src" ] drv) runtimeDeps;
> +  # json = builtins.toFile "instructions.json" (builtins.toJSON data);
> +  srcs = with lib; catAttrs "src" runtimeDeps;
> +in stdenv.mkDerivation rec {
> +  name = "${python.libPrefix}-bootstrapped-build-installer";

I think it would be nice if we had some version attribute but honestly I have no idea what we should use because this is just a collection of files.
