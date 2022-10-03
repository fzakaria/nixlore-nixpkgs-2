From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fs-uae-launcher Qt wrapping issue
Date: Mon, 03 Oct 2022 12:46:05 +0000
Message-ID: <194206.rc985740948@nixpkgs.nixlore.dev>
In-Reply-To: <194206.patch.48f810bd79db@nixpkgs.nixlore.dev>
References: <194206@nixpkgs.nixlore.dev> <194206.patch.48f810bd79db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194206#discussion_r985740948
X-GitHub-Login: IvarWithoutBones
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

Are both gtk and qt really required? The issue you linked only mentions qt. I've never seen a program use both of these frameworks before.
