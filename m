From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: fix icons
Date: Sun, 07 Mar 2021 16:58:13 +0000
Message-ID: <115342.rc589058118@nixpkgs.nixlore.dev>
In-Reply-To: <115342.patch.e0dc425a7499@nixpkgs.nixlore.dev>
References: <115342@nixpkgs.nixlore.dev> <115342.patch.e0dc425a7499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115342#discussion_r589058118
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
> @@ -16,12 +25,25 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +  ];
>  
> +  # wrapGAppsHook seems to be not cross-compile ready
> +  strictDeps = false;

Maybe someone can explain me what is going on here.
