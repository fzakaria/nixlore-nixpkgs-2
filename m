From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-music: 0.11.10 -> 0.11.11
Date: Mon, 12 Apr 2021 16:12:06 +0000
Message-ID: <119204.rc611767531@nixpkgs.nixlore.dev>
In-Reply-To: <119204.rc611627392@nixpkgs.nixlore.dev>
References: <119204@nixpkgs.nixlore.dev> <119204.rc611627392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119204#discussion_r611767531
X-GitHub-Login: sumnerevans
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

I am now using the upstream unit tests directly, rather than relying on the imports check. https://nixos.org/manual/nixpkgs/unstable/#using-pythonimportscheck says that it's "highly preferred" to use unit tests over the `pythonImportsCheck`.

If you want I can add it back, but it's redundant considering that the unit tests import the module and much more.
