From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noaa-apt: init at 1.2.0
Date: Sat, 29 Aug 2020 06:04:46 +0000
Message-ID: <96519.rc479613328@nixpkgs.nixlore.dev>
In-Reply-To: <96519.patch.a97efc7442bf@nixpkgs.nixlore.dev>
References: <96519@nixpkgs.nixlore.dev> <96519.patch.a97efc7442bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96519#discussion_r479613328
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/noaa-apt/default.nix b/pkgs/applications/radio/noaa-apt/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    # Desktop icon.
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp $src/debian/ar.com.mbernardi.noaa-apt.desktop $out/share/applications/
> +    cp $src/debian/noaa-apt.png $out/share/icons/hicolor/48x48/apps/
> +    cp $src/debian/noaa-apt.svg $out/share/icons/hicolor/scalable/apps/

(Untested, but to give an idea.)

```suggestion
    install -Dm644 -t $out/share/applications $src/debian/ar.com.mbernardi.noaa-apt.desktop 
    install -Dm644 -t $out/share/icons/hicolor/48x48/apps $src/debian/noaa-apt.png 
    install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/debian/noaa-apt.svg 
```
