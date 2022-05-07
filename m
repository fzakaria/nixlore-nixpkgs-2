From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: fix unbound variables
Date: Sat, 07 May 2022 19:43:54 +0000
Message-ID: <171820.rc867388166@nixpkgs.nixlore.dev>
In-Reply-To: <171820.rc867323727@nixpkgs.nixlore.dev>
References: <171820@nixpkgs.nixlore.dev> <171820.rc867323727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171820#discussion_r867388166
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -409,9 +409,7 @@ stdenv.mkDerivation rec {
>      LD_LIBRARY_PATH=$libPath $TBB_IN_STORE/TorBrowser/Tor/tor --version >/dev/null
>  
>      echo "Checking tor-browser wrapper ..."
> -    DISPLAY="" MOZ_ENABLE_WAYLAND="" WAYLAND_DISPLAY="" XAUTHORITY="" \
> -      XCURSOR_PATH="" XDG_RUNTIME_DIR="" XDG_SESSION_TYPE="" \
> -      DBUS_SESSION_BUS_ADDRESS="" TBB_HOME=$(mktemp -d) \
> +      TBB_HOME=$(mktemp -d) \

I think there are valid use cases for disabling the build sandbox on linux, at least there used to be, e.g. if you are stuck with a kernel you have no control over, that does not allow for user namespace. But maybe its ok to rely on the sandbox these days.. not sure
