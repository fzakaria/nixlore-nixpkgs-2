From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-music: 0.11.10 -> 0.11.11
Date: Sat, 17 Apr 2021 15:18:20 +0000
Message-ID: <119204.rc615266973@nixpkgs.nixlore.dev>
In-Reply-To: <119204.rc611627392@nixpkgs.nixlore.dev>
References: <119204@nixpkgs.nixlore.dev> <119204.rc611627392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119204#discussion_r615266973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -53,9 +61,12 @@ python3Packages.buildPythonApplication rec {
>    # https://github.com/NixOS/nixpkgs/issues/56943
>    strictDeps = false;
>  
> -  # no tests
> -  doCheck = false;
> -  pythonImportsCheck = [ "sublime_music" ];

checkInput can contain extra packages which can hide import errors. It doesn't hurt to add a pythonImportsCheck and adds some safety to not miss depedencies.
