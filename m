From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-static: Add static dependencies to LDFLAGS
Date: Tue, 24 Nov 2020 01:22:34 +0000
Message-ID: <103443.rc529102469@nixpkgs.nixlore.dev>
In-Reply-To: <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
References: <103443@nixpkgs.nixlore.dev> <103443.patch.b5c265e19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103443#discussion_r529102469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -80,13 +88,14 @@ stdenv.mkDerivation rec {
> [...]
>  
>    # Enable X11 autolaunch support in libdbus. This doesn't actually depend on X11
>    # (it just execs dbus-launch in dbus.tools), contrary to what the configure script demands.
>    # problems building without x11Support so disabled in that case for now
>    NIX_CFLAGS_COMPILE = lib.optionalString x11Support "-DDBUS_ENABLE_X11_AUTOLAUNCH=1";
> -  NIX_CFLAGS_LINK = lib.optionalString (!stdenv.isDarwin) "-Wl,--as-needed";
> +  NIX_CFLAGS_LINK = (lib.optionalString (!stdenv.isDarwin) "-Wl,--as-needed") +
> +    (lib.optionalString stdenv.hostPlatform.isStatic " -lX11 -lxcb -lXau -lXdmcp");

```suggestion
  NIX_CFLAGS_LINK = (lib.optionalString (!stdenv.isDarwin) "-Wl,--as-needed")
    + (lib.optionalString stdenv.hostPlatform.isStatic " -lX11 -lxcb -lXau -lXdmcp");
```
