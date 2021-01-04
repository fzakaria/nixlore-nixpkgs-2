From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Mon, 04 Jan 2021 16:35:09 +0000
Message-ID: <108402.rc551427607@nixpkgs.nixlore.dev>
In-Reply-To: <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r551427607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/appgate-sdp/default.nix b/pkgs/applications/networking/appgate-sdp/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +}:
> +with stdenv.lib;
> +let
> +  deps = [ alsaLib at-spi2-atk at-spi2-core atk cairo cups curl dbus expat gdk-pixbuf glib gtk3 libuuid lttng-ust libsecret nspr nss pango python37 python37Packages.dbus-python libX11 libXScrnSaver libXcomposite libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender libXtst libxcb stdenv.cc.cc libappindicator-gtk3 ];
> +  rpath = makeLibraryPath deps + ":${stdenv.cc.cc.lib}/lib64";
> +in
> +stdenv.mkDerivation rec {
> +  name = "appgate-sdp-${version}";

```suggestion
  pname = "appgate-sdp";
```
