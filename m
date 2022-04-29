From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Wayland support (2nd try)
Date: Fri, 29 Apr 2022 17:07:34 +0000
Message-ID: <168497.rc861991577@nixpkgs.nixlore.dev>
In-Reply-To: <168497.patch.73e52ad75aa8@nixpkgs.nixlore.dev>
References: <168497@nixpkgs.nixlore.dev> <168497.patch.73e52ad75aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168497#discussion_r861991577
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -404,7 +409,9 @@ stdenv.mkDerivation rec {
>      LD_LIBRARY_PATH=$libPath $TBB_IN_STORE/TorBrowser/Tor/tor --version >/dev/null
>  
>      echo "Checking tor-browser wrapper ..."
> -    DISPLAY="" XAUTHORITY="" DBUS_SESSION_BUS_ADDRESS="" TBB_HOME=$(mktemp -d) \
> +    DISPLAY="" MOZ_ENABLE_WAYLAND="" WAYLAND_DISPLAY="" XAUTHORITY="" \
> +      XCURSOR_PATH="" XDG_RUNTIME_DIR="" XDG_SESSION_TYPE="" \
> +      DBUS_SESSION_BUS_ADDRESS="" TBB_HOME=$(mktemp -d) \

could you check if its necessary to set these to "" and if its not necessary then could you make a pr which removes them
