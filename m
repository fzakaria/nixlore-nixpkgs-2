From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Thu, 07 Jan 2021 16:29:54 +0000
Message-ID: <108366.rc553438323@nixpkgs.nixlore.dev>
In-Reply-To: <108366.rc551142269@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.rc551142269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r553438323
X-GitHub-Login: SuperSandro2000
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

Hooks and setup scripts might expect the phase to exist and do something. Generally use pre and post and as a last resort overwrite something with adding runHook preConfigure and runHook postConfigure.
