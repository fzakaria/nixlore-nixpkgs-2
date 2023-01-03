From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Tue, 03 Jan 2023 15:51:50 +0000
Message-ID: <201951.rc1060716308@nixpkgs.nixlore.dev>
In-Reply-To: <201951.patch.34e2d7945041@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev> <201951.patch.34e2d7945041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#discussion_r1060716308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -127,64 +164,66 @@ in
> [...]
> -      which
> -      emojiPythonEnv
> -    ];
> +  noto-fonts-emoji =
> +    let
> +      version = "2.038";
> +      emojiPythonEnv =
> +        buildPackages.python3.withPackages (p: with p; [ fonttools nototools ]);

```suggestion
      emojiPythonEnv = buildPackages.python3.withPackages (p: with p; [ fonttools nototools ]);
```
