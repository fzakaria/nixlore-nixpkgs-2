From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.1 -> 2.0.25
Date: Tue, 20 Jul 2021 07:54:33 +0000
Message-ID: <130706.rc672892640@nixpkgs.nixlore.dev>
In-Reply-To: <130706.patch.e444bd981505@nixpkgs.nixlore.dev>
References: <130706@nixpkgs.nixlore.dev> <130706.patch.e444bd981505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130706#discussion_r672892640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -26,21 +26,40 @@ stdenv.mkDerivation rec {
> [...]
> +    # Important note: with non-nix clang, sysroot/include dir ends up being the last
> +    # in the include search order, right after the resource root.
> +    # Hence usage of -idirafter. Clang also documents an -isystem-after flag
> +    # but it doesn't appear to work
> +    substituteInPlace emcc.py \
> +      --replace \
> +        "['--sysroot=' + shared.Cache.get_sysroot(absolute=True)]" \
> +        "['--sysroot=' + shared.Cache.get_sysroot(absolute=True), '-resource-dir=${resourceDir}', '-idirafter' + shared.Cache.get_sysroot(absolute=True) + os.path.join('/include'), '-iwithsysroot' + os.path.join('/include','c++','v1')]"

Maybe we should use a patch instead.
