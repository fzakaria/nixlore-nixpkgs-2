From: "drodriguez" <drodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Mon, 12 Apr 2021 20:55:03 +0000
Message-ID: <118781.rc611947888@nixpkgs.nixlore.dev>
In-Reply-To: <118781.rc611331002@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev> <118781.rc611331002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#discussion_r611947888
X-GitHub-Login: drodriguez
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

That would apply to a lot more cases. It does remove the problems that I am more affected by, and I am sure it fixes some problems that people might find (for example the changes to the Android file). However, I think it has some false positives that I am not sure if they will affect other Nix packages. Some of the cases are when `/usr` is used attached to a switch like `-L`, `-rpath,`, and others. There's other examples in the above diff that should be evaluated (there's usage of `/usr` in the middle of regexes, which means that things like `^` and `|` might need to be considered.

To be clear, if you want me to change the PR to use your regex, I am not opposing. I will double check, but I think it fixes my problem as well as my version, but I think it introduces a lot more changes and might affect a lot more packages.

Also, if you prefer it, I can leave the `sed` line as it was before, and post-process the files I am interested in fixing with a simple `substituteInPlace` (sadly `patches` is applied just before `preConfigure`).
