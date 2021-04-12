From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Mon, 12 Apr 2021 05:11:31 +0000
Message-ID: <118781.rc611331002@nixpkgs.nixlore.dev>
In-Reply-To: <118781.patch.b761bb23538e@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev> <118781.patch.b761bb23538e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#discussion_r611331002
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -4,10 +4,14 @@ addCMakeParams() {
> [...]
> +    # _CMAKE_OSX_SYSROOT_PATH or sdk_path variables preceding it. Those cases
> +    # happen in the files related to the Darwin platform, and they relate to
> +    # the Xcode SDK. Replacing by /var/empty in those cases would be incorrect.
>      echo "fixing cmake files..."
>      find "$1" \( -type f -name "*.cmake" -o -name "*.cmake.in" -o -name CMakeLists.txt \) -print |
>          while read fn; do
> -            sed -e 's^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
> +            sed -e '/\${\(_CMAKE_OSX_SYSROOT_PATH\|sdk_path\)}\/usr/! s^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"

```suggestion
            sed -e 's#\(\s\|"\|^\)/usr\(\s\|/\|$\)#\1/var/empty\2#g' -e 's#\(\s\|"\|^\)/opt\(\s\|/\|$\)#\1/var/empty\2#g' < "$fn" > "$fn.tmp"
```
