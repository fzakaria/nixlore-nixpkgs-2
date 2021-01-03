From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: init at 1.6
Date: Sun, 03 Jan 2021 23:03:42 +0000
Message-ID: <108346.rc551065806@nixpkgs.nixlore.dev>
In-Reply-To: <108346.patch.9c8de43f3c04@nixpkgs.nixlore.dev>
References: <108346@nixpkgs.nixlore.dev> <108346.patch.9c8de43f3c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108346#discussion_r551065806
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    substituteInPlace linux/src/droidcam.c \
> +      --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/droidcam.png"
> +  '';
> + 
> +  preBuild = ''
> +    cd linux
> +    makeFlagsArray+=("JPEG=$(pkg-config --libs --cflags libturbojpeg)")
> +  '';

```suggestion
    makeFlagsArray+=("USBMUXD=$(pkg-config --libs --cflags libusbmuxd-2.0)")
  '';
```
