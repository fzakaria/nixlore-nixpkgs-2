From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: fix hardcoded paths
Date: Wed, 19 Apr 2023 03:32:51 +0000
Message-ID: <226978.rc1170771290@nixpkgs.nixlore.dev>
In-Reply-To: <226978.patch.1504fcb1b05f@nixpkgs.nixlore.dev>
References: <226978@nixpkgs.nixlore.dev> <226978.patch.1504fcb1b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226978#discussion_r1170771290
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/0003-search-in-XDG-directories.patch b/pkgs/desktops/deepin/go-package/dde-daemon/0003-search-in-XDG-directories.patch
> @@ -140,30 +161,6 @@ index 8863d6c2..dd6f8e16 100644
> [...]
> - 
> - var pathDirCodeMap map[string]string
> -@@ -20,6 +22,10 @@ func initPathDirCodeMap() {
> - 		"/usr/local/share/applications/": "/L@",
> - 	}
> - 
> -+	for _, dataPath := range xdg.DataDirs {
> -+		pathDirCodeMap[dataPath] = "/S@"

This patch don't work,  although `/run/current-system/sw/share` should not be used directly, let's temporarily use


This function has been rewritten in c++: https://github.com/linuxdeepin/dde-appearance
