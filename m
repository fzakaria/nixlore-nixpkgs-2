From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime-music: 0.11.7 -> 0.11.10
Date: Tue, 24 Nov 2020 07:49:36 +0000
Message-ID: <99663.rc529264798@nixpkgs.nixlore.dev>
In-Reply-To: <99663.rc517257884@nixpkgs.nixlore.dev>
References: <99663@nixpkgs.nixlore.dev> <99663.rc517257884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99663#discussion_r529264798
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -51,10 +52,20 @@ python3Packages.buildPythonApplication rec {
>    # https://github.com/NixOS/nixpkgs/issues/56943
>    strictDeps = false;
>  
> +  postInstall = ''
> +    install -Dm444 sublime-music.desktop      -t $out/share/applications

@jtojnar I opened this issue on the Sublime Music repo: https://gitlab.com/sublime-music/sublime-music/-/issues/282

I just migrated Sublime Music from setuptools+Pipenv to poetry, and I really don't want to have to make another major infrastructure change anytime soon. I can try to figure out how to make Poetry install the files in the correct locations, but that's fairly involved and is going to be low priority considering there are still many user-visible bugs and missing features in Sublime Music that need to be solved before I try and improve this process.

Considering that the approach I've taken in this PR works, I am inclined to ask to have this merged and revisit this process later once I find the time (or once somebody comes along and contributes a fix for this to the Sublime Music project :joy:).
