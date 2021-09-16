From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Thu, 16 Sep 2021 20:17:10 +0000
Message-ID: <137247.rc710444870@nixpkgs.nixlore.dev>
In-Reply-To: <137247.patch.7453a7983027@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.patch.7453a7983027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r710444870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +    wrapQtAppsHook
> +  ] ++ lib.optional (!stdenv.isLinux) qtinstaller;
> +
> +  buildInputs = [
> +    qtbase
> +    qmltermwidget
> +    qtdeclarative
> +  ] ++ lib.optionals (stdenv.isDarwin) [ CoreFoundation Security ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
```
