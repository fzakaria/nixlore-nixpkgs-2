From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 04 Jan 2021 22:53:17 +0000
Message-ID: <108366.rc551616337@nixpkgs.nixlore.dev>
In-Reply-To: <108366.rc551142269@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.rc551142269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r551616337
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/click/default.nix b/pkgs/desktops/lomiri/click/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pname = "click-unstable";
> +    inherit version src;
> +
> +    nativeBuildInputs = [ perl wrapGAppsHook ];
> +
> +    propagatedBuildInputs = [ click-c ] ++ (with python3.pkgs; [ chardet pygobject3 ]);
> +
> +    configurePhase = ''

Why not? The default configurePhase does nothing here and I haven't been successful with getting the configure script to run successfully under `buildPythonApplication` yet. It works in the `click-c` derivation and generates files that are needed for the python part to work (like the setup.py file). The copying around is essentially replacing `./configure`.
