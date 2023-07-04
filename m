From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Tue, 04 Jul 2023 15:38:12 +0000
Message-ID: <240974.rc1252175283@nixpkgs.nixlore.dev>
In-Reply-To: <240974.patch.d08c422dfb90@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev> <240974.patch.d08c422dfb90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#discussion_r1252175283
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -11,6 +12,10 @@ webcord.overrideAttrs (old: {
>      })
>    ];
>  
> +  # Webcord has updated to electron 25, but that causes a segfault
> +  # when launching webcord-vencord on wayland, so downgrade it for now.
> +  electron_25 = electron_24;

This doesn't actually do anything since `overrideAttrs` is for overriding attributes passed to mkDerivation.

To override electron_25 we need to use `override`

I don't know if there's a better way to do this, but that works:

```nix
{ webcord
, substituteAll
, lib
, vencord-web-extension
, electron_24
,
}:
(webcord.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ [
    (substituteAll {
      src = ./add-extension.patch;
      vencord = vencord-web-extension;
    })
  ];

  meta = with lib;
    old.meta
    // {
      description = "Webcord with Vencord web extension";
      maintainers = with maintainers; [ FlafyDev NotAShelf ];
    };
})).override {
  # Webcord has updated to electron 25, but that causes a segfault
  # when launching webcord-vencord on wayland, so downgrade it for now.
  electron_25 = electron_24;
}
```
