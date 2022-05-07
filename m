From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: fix unbound variables
Date: Sat, 07 May 2022 12:46:08 +0000
Message-ID: <171820.rc867348490@nixpkgs.nixlore.dev>
In-Reply-To: <171820.rc867323727@nixpkgs.nixlore.dev>
References: <171820@nixpkgs.nixlore.dev> <171820.rc867323727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171820#discussion_r867348490
X-GitHub-Login: Artturin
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

yeah maybe

sandbox builds were enabled on linux by default in [2019](https://nixos.org/manual/nix/stable/release-notes/rl-2.2.html?highlight=sandbox#release-22-2019-01-11) while those were added in [2017](https://github.com/nixos/nixpkgs/commit/ecd0e1a2c736a9a609cd820de0cb2861129482c3)
