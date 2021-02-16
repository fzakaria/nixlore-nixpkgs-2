From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Tue, 16 Feb 2021 07:40:48 +0000
Message-ID: <112302.rc576605485@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r576605485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/4.9.nix b/pkgs/applications/version-management/mercurial/4.9.nix
> @@ -21,7 +21,8 @@ in python2Packages.buildPythonApplication {
>  
>    inherit python; # pass it so that the same version can be used in hg2git
>  
> -  buildInputs = [ makeWrapper docutils unzip ]
> +  nativeBuildInputs = [ unzip ];
> +  buildInputs = [ makeWrapper docutils ]

makeWrapper also should move in another PR.
