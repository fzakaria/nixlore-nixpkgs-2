From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 01:23:14 +0000
Message-ID: <163352.rc822211782@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822188104@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822188104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822211782
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenvNoCC, jdk11, makeWrapper, hicolor-icon-theme, fetchzip, fetchgit }:
> +
> +let
> +  pkgbuild = fetchgit {

Thx for the review again Anderson, I was waiting for someone to ask as this has to do with the reproducibility of this derivation. There are three files I'm getting from the aur pkgbuild: copyright file, the desktop file and the desktop icon. I could forgo the first two since they are text files, as I could either hardcode them or use the proper tools like makeDesktopItem. However, the desktop icon should be hosted in a website whereas it can be fetched using the same url for at least 10 years. Having this in mind, fetching the icon from the government website seems prone to failure, as they can, and most likely will, change urls. 

I thought about creating a personal github only for those three files but it seems unecessary whereas there is already a git repo (although from aur git) with those. I'm looking for a better solution, but this is what I've got so far.
