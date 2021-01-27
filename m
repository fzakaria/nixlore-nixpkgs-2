From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Wed, 27 Jan 2021 16:01:51 +0000
Message-ID: <110810.rc565429894@nixpkgs.nixlore.dev>
In-Reply-To: <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.patch.44f4a61fc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r565429894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/base.nix b/pkgs/misc/emulators/yuzu/base.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "-DENABLE_QT_TRANSLATION=ON"
> +    "-DYUZU_USE_QT_WEB_ENGINE=ON"
> +    "-DUSE_DISCORD_PRESENCE=ON"
> +  ];
> +
> +  # Trick the configure system. This prevents a check for submodule directories.
> +  preConfigure = ''
> +    rm -f .gitmodules

```suggestion
    rm .gitmodules
```

We want to notice when that file is no longer there.
