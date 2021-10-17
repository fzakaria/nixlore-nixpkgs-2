From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sun, 17 Oct 2021 15:56:37 +0000
Message-ID: <139657.rc730437170@nixpkgs.nixlore.dev>
In-Reply-To: <139657.patch.697277d7da81@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev> <139657.patch.697277d7da81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#discussion_r730437170
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/patches/0001-fix-add-executable-bit.patch b/pkgs/desktops/plasma-5/patches/0001-fix-add-executable-bit.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -2,7 +2,7 @@ file(GLOB_RECURSE SCSS_SOURCES "*.scss")
> + file(GLOB CSS_SOURCES "*.css")
> + file(GLOB_RECURSE GTK2_SOURCES "gtk2/*")
> +
> +-configure_file(build_theme.sh.cmake ${CMAKE_CURRENT_BINARY_DIR}/build_theme.sh @ONLY)
> ++configure_file(build_theme.sh.cmake ${CMAKE_CURRENT_BINARY_DIR}/build_theme.sh FILE_PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE @ONLY)

Nitpick: Wouldn't better to simply add a `chmod +x` on `preBuild` or something like that, instead of a full patch? Would be easier to overwrite/inspect and less prone to getting out of date.
