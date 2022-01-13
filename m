From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Thu, 13 Jan 2022 00:17:55 +0000
Message-ID: <154751.rc783538048@nixpkgs.nixlore.dev>
In-Reply-To: <154751.patch.55460106baa0@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev> <154751.patch.55460106baa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#discussion_r783538048
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +lib.makeScopeWithSplicing splicePackages newScope {
> +  selfBuildBuild = pkgsBuildBuild.gnome;
> +  selfBuildHost = pkgsBuildHost.gnome;
> +  selfBuildTarget = pkgsBuildTarget.gnome;
> +  selfHostHost = pkgsHostHost.gnome;
> +  selfTargetTarget = pkgsTargetTarget.gnome or {};
> +} (self: { }) (spliced0: { })
> +(self: with self; {

Not the `with self;` allows similar issues to creep. I would recommend possibly getting rid of that and using `pkgs*.gnome` and `self` explicitly
