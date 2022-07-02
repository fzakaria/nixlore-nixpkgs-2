From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: add support for aarch64 platforms
Date: Sat, 02 Jul 2022 15:10:24 +0000
Message-ID: <179649.rc912371943@nixpkgs.nixlore.dev>
In-Reply-To: <179649.patch.7d072a2e4437@nixpkgs.nixlore.dev>
References: <179649@nixpkgs.nixlore.dev> <179649.patch.7d072a2e4437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179649#discussion_r912371943
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -55,63 +65,80 @@ let
> [...]
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${luajit52}/include";
> +  NIX_CFLAGS_LINK = "-L${luajit52}/lib";
> +
> +  configurePhase = ''
> +    export FORCE_GIT_VERSION=${version}
> +    mkdir build-dir

That being said, it is better to document it.

```suggestion
    # Workaround for a Nixpkgs bug; remove when the fix arrives
    mkdir build-dir
```
