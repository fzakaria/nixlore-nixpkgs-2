From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Wed, 15 Jun 2022 15:55:08 +0000
Message-ID: <177658.rc898156564@nixpkgs.nixlore.dev>
In-Reply-To: <177658.rc897227015@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.rc897227015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r898156564
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -90,6 +101,17 @@ stdenv.mkDerivation rec {
> [...]
> +  # and gstreamer paths.
> +  GI_TYPELIB_PATH = "${placeholder "out"}/lib/girepository-1.0";
> +  GST_PLUGIN_SYSTEM_PATH_1_0 = "${placeholder "out"}/lib/gstreamer-1.0";
> +
> +  QT_PLUGIN_PATH = "${qtbase.bin}/${qtbase.qtPluginPrefix}";
> +
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")

@lovesegfault :

This was a clumsy attempt at concisely avoiding double wrapping while still making use of the hooks. 

In f2b2439a70e251289b27c3d0c2fc7d8bd2d855e4, I refactored it as:

```nix
  dontWrapQtApps = true;

  preFixup = ''
    gappsWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```

which should be much better and allow for optional gui (I just added a new `withGui` flag).
