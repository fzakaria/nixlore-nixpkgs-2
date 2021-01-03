From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: init at 1.6
Date: Sun, 03 Jan 2021 21:41:07 +0000
Message-ID: <108346.rc551057726@nixpkgs.nixlore.dev>
In-Reply-To: <108346.patch.9c8de43f3c04@nixpkgs.nixlore.dev>
References: <108346@nixpkgs.nixlore.dev> <108346.patch.9c8de43f3c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108346#discussion_r551057726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    alsaLib
> +    speex
> +    libusbmuxd
> +    libappindicator-gtk3
> +  ];
> + 
> +  postPatch = ''
> +    substituteInPlace linux/src/droidcam.c --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/droidcam.png"

```suggestion
    substituteInPlace linux/src/droidcam.c \
      --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/droidcam.png"
```
