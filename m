From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Wed, 04 Jan 2023 21:44:35 +0000
Message-ID: <209086.rc1061908091@nixpkgs.nixlore.dev>
In-Reply-To: <209086.patch.2410b9204b49@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev> <209086.patch.2410b9204b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#discussion_r1061908091
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/linux.nix b/pkgs/applications/video/vlc/linux.nix
> @@ -0,0 +1,234 @@
> [...]
> +    taglib
> +    zlib
> +  ] ++ (with xorg; [ libSM libXpm libXv libXvMC xcbutilkeysyms ])
> +  ++ optional (!stdenv.hostPlatform.isAarch && !onlyLibVLC) live555
> +  ++ optional jackSupport libjack2
> +  ++ optionals chromecastSupport [ libmicrodns protobuf ]
> +  ++ optionals skins2Support
> +    (with xorg; [ freetype libXext libXinerama libXpm ])

The original `default.nix` has
```nix
  optionals skins2Support (with xorg; [
    freetype
    libXext
    libXinerama
    libXpm
  ])
```

so reformatting with `nixfmt` and then `nixpkgs-fmt` causes inconsistencies. I suggest leaving the original content untouched instead.
