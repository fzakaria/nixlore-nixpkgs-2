From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamehub: init at 0.16.0-1
Date: Mon, 05 Apr 2021 16:55:55 +0000
Message-ID: <99957.rc607200304@nixpkgs.nixlore.dev>
In-Reply-To: <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev> <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957#discussion_r607200304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ninja
> +    vala
> +    pkg-config
> +    desktop-file-utils
> +    wrapGAppsHook
> +
> +  ];
> +  propagatedBuildInputs = [

I don't think the usage of propagatedBuildInputs here is correct. Libraries which are linked against should go to buildInputs. Executables which are needed at runtime should be made available using makeWrapper.
