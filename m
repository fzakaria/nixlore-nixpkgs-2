From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 15:08:03 +0000
Message-ID: <190790.rc967843776@nixpkgs.nixlore.dev>
In-Reply-To: <190790.patch.54bac09fa795@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev> <190790.patch.54bac09fa795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967843776
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
> @@ -43,7 +43,7 @@ in let
>      nativeBuildInputs = [ zip unzip makeWrapper wrapGAppsHook ];
>  
>      # make exec.py in Default.sublime-package use own bash with an LD_PRELOAD instead of "/bin/bash"
> -    patchPhase = ''
> +    postPatch = ''

This shouldn't run the hooks if it isn't a phase.
