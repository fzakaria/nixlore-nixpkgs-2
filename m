From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gobject-introspection:_fix_pkgsCross.gnu32.gobj?= =?utf-8?q?ect-introspection_from=E2=80=A6?=
Date: Fri, 07 Apr 2023 21:16:10 +0000
Message-ID: <225172.rc1160968836@nixpkgs.nixlore.dev>
In-Reply-To: <225172.patch.437c5b6e082e@nixpkgs.nixlore.dev>
References: <225172@nixpkgs.nixlore.dev> <225172.patch.437c5b6e082e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225172#discussion_r1160968836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Build definition checks for the Python modules needed at runtime by importing them.
>      (buildPackages.python3.withPackages pythonModules)
>      finalAttrs.setupHook # move .gir files
> -  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ gobject-introspection-unwrapped ];
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ gobject-introspection-unwrapped ];

Please add a comment why canExecute cannot be used here
