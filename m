From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: cleanup
Date: Mon, 18 Apr 2022 13:56:49 +0000
Message-ID: <169136.rc852134621@nixpkgs.nixlore.dev>
In-Reply-To: <169136.patch.b587fa2897da@nixpkgs.nixlore.dev>
References: <169136@nixpkgs.nixlore.dev> <169136.patch.b587fa2897da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169136#discussion_r852134621
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -89,22 +91,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> -  passthru = {
> -    updateScript = ./update.py;
> -  };
> -

There is no updater in fetchFromGitHub, only downloader
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix
