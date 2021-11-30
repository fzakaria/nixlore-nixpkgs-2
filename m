From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:38:52 +0000
Message-ID: <148006.rc759193724@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759193724
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -135,20 +197,14 @@ rec {
> [...]
> -    buildCommand = ''
> -      dropinDir="$out/eclipse/dropins/"
> -      mkdir -p $dropinDir
> -      cp -v $src $dropinDir/${name}.jar
> -    '';
> -
>      meta = with lib; {
>        description = "A powerful parser generator for processing structured text or binary files";

Not sure why these were using buildEclipsePluginBase to begin with, buildEclipsePlugin would always have been simpler. But this is now a forced move, since buildEclipsePluginBase doesn't work any more.
