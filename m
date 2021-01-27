From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Wed, 27 Jan 2021 20:01:05 +0000
Message-ID: <110810.rc565596135@nixpkgs.nixlore.dev>
In-Reply-To: <110810.rc565429894@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.rc565429894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r565596135
X-GitHub-Login: IvarWithoutBones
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

As I've stated in your original review, not all branches of yuzu have this file present. For example, the "yuzu-ea" one we use in this derivation does not. Your suggested change causes a build failure on this branch.
