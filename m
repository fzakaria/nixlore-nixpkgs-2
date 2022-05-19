From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/redmine: Rework module
Date: Thu, 19 May 2022 00:35:19 +0000
Message-ID: <171930.rc876486913@nixpkgs.nixlore.dev>
In-Reply-To: <171930.patch.562bc5c2a9c4@nixpkgs.nixlore.dev>
References: <171930@nixpkgs.nixlore.dev> <171930.patch.562bc5c2a9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171930#discussion_r876486913
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -225,16 +276,21 @@ in
> [...]
> -        scm_darcs_command = "${pkgs.darcs}/bin/darcs";
> +        scm_subversion_command = if cfg.components.subversion then "${pkgs.subversion}/bin/svn" else "";
> +        scm_mercurial_command = if cfg.components.mercurial then "${pkgs.mercurial}/bin/hg" else "";
> +        scm_git_command = if cfg.components.git then "${pkgs.git}/bin/git" else "";
> +        scm_cvs_command = if cfg.components.cvs then "${pkgs.cvs}/bin/cvs" else "";
> +        scm_bazaar_command = if cfg.components.breezy then "${pkgs.breezy}/bin/bzr" else "";
> +        imagemagick_convert_command = if cfg.components.imagemagick then "${pkgs.imagemagick}/bin/convert" else "";
> +        gs_command = if cfg.components.ghostscript then "${pkgs.ghostscript}/bin/gs" else "";

Is there a difference between providing an empty value vs not providing the key at all?
