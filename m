From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Thu, 08 Apr 2021 07:54:50 +0000
Message-ID: <118781.rc609418440@nixpkgs.nixlore.dev>
In-Reply-To: <118781.patch.b761bb23538e@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev> <118781.patch.b761bb23538e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#discussion_r609418440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -7,7 +7,7 @@ fixCmakeFiles() {
>      echo "fixing cmake files..."
>      find "$1" \( -type f -name "*.cmake" -o -name "*.cmake.in" -o -name CMakeLists.txt \) -print |
>          while read fn; do
> -            sed -e 's^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
> +            sed -e '/\${\(_CMAKE_OSX_SYSROOT_PATH\|sdk_path\)}\/usr/! s^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"

Can we add a comment to explain this rather complex sed? Maybe something like we replace X but ignore Y because it breaks on darwin.
