From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcprime: fix application dirs
Date: Wed, 28 Jul 2021 11:24:31 +0000
Message-ID: <131748.rc678211293@nixpkgs.nixlore.dev>
In-Reply-To: <131748.patch.7b299ee7341b@nixpkgs.nixlore.dev>
References: <131748@nixpkgs.nixlore.dev> <131748.patch.7b299ee7341b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131748#discussion_r678211293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcprime/0001-fix-application-dirs.patch b/pkgs/development/libraries/libcprime/0001-fix-application-dirs.patch
> @@ -0,0 +1,28 @@
> [...]
> + SystemXdgMime::SystemXdgMime() {
> +
> + 	appsDirs << QDir::home().filePath( ".local/share/applications/" );
> +-	appsDirs << "/usr/local/share/applications/" << "/usr/share/applications/";
> +-	appsDirs << "/usr/share/applications/kde4/" << "/usr/share/gnome/applications/";
> ++	appsDirs << "/run/current-system/sw/share/applications/";
> ++	appsDirs << "/run/current-system/sw/share/applications/kde4/";
> ++	appsDirs << "/run/current-system/sw/share/gnome/applications/";

This wouldn't work on none nixos, right?
