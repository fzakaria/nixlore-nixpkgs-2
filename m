From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 24 May 2022 17:43:49 +0000
Message-ID: <167234.rc880790775@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r880790775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -21,47 +61,30 @@ in buildPythonApplication rec {
> [...]
> +    export HOME="/tmp"
>    '';
>  
> -  # https://github.com/NixOS/nixpkgs/issues/149812
> -  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
> -  strictDeps = false;
> +  # patch #1106 is incompatible with the 5.1.5 tests
> +  doCheck = false;

Why?
