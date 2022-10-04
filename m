From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fs-uae-launcher Qt wrapping issue
Date: Tue, 04 Oct 2022 16:19:06 +0000
Message-ID: <194206.rc987091884@nixpkgs.nixlore.dev>
In-Reply-To: <194206.rc985740948@nixpkgs.nixlore.dev>
References: <194206@nixpkgs.nixlore.dev> <194206.rc985740948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194206#discussion_r987091884
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/fs-uae/launcher.nix b/pkgs/applications/emulators/fs-uae/launcher.nix
> @@ -15,29 +10,26 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [
> -    gettext
> -    makeWrapper
> -    python3
> -  ];
> +  nativeBuildInputs = [ gettext python3 wrapQtAppsHook wrapGAppsHook ];

Nope, you are right. The gtk wrapper for sway on my system broke, so I'm seeing an error.
