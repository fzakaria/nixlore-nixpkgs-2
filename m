From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add xdg_utils to runtime deps
Date: Fri, 05 Feb 2021 17:31:43 +0000
Message-ID: <112028.rc571133260@nixpkgs.nixlore.dev>
In-Reply-To: <112028.rc570992177@nixpkgs.nixlore.dev>
References: <112028@nixpkgs.nixlore.dev> <112028.rc570992177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112028#discussion_r571133260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
>    buildInputs = [ gsettings-desktop-schemas ] ++ systemLibs;
> +  propagatedBuildInputs = [ xdg_utils ];

I asked on IRC:
```
18:28:00 <symphorien[m]> <supersandro2000 "propagatedBuildInputs or makeWra"> propagated build inputs only work inside a nix build (or nix-shell)
18:28:15 <symphorien[m]> so only wrapping PATH or patching the source is correct
```
