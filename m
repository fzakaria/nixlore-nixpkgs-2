From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tblite: init at 0.3.0
Date: Thu, 16 Mar 2023 13:37:27 +0000
Message-ID: <221291.rc1138678837@nixpkgs.nixlore.dev>
In-Reply-To: <221291.rc1138638516@nixpkgs.nixlore.dev>
References: <221291@nixpkgs.nixlore.dev> <221291.rc1138638516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221291#discussion_r1138678837
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = tblite.pname;
> +  version = tblite.version;
> +
> +  src = tblite.src;
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +
> +  buildInputs = [ tblite ];

Ah yes, we do. Building the python interface is a three step procedure:

  1. Build the Fortran lib (the original tblite derivation)
  2. Build C-Interface (`configurePhase` in `python.nix`)
  3. Build the Python package around the C-Interface

It explicitly requires to have completed step 1 first and install tblite with tblite.pc files. Thus, yes we need it.
