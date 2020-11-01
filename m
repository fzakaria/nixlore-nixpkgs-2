From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: Add builtin support for browser source
Date: Sun, 01 Nov 2020 09:22:13 +0000
Message-ID: <99284.rc515591756@nixpkgs.nixlore.dev>
In-Reply-To: <99284.patch.cbcb8418746e@nixpkgs.nixlore.dev>
References: <99284@nixpkgs.nixlore.dev> <99284.patch.cbcb8418746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99284#discussion_r515591756
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -73,13 +76,29 @@ in mkDerivation rec {
> [...]
> +    for i in ${libcef}/share/cef/*; do
> +      cp -r $i cef/Release/
> +      cp -r $i cef/Resources/
> +    done
> +    cp -r ${libcef}/lib/libcef.so cef/Release/
> +    cp -r ${libcef}/lib/libcef_dll_wrapper.a cef/libcef_dll_wrapper/
> +    cp -r ${libcef}/include cef/
> +    ls -R cef

This line should probably be removed
