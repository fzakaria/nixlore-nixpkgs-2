From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Tue, 16 May 2023 19:06:07 +0000
Message-ID: <215561.rc1195584462@nixpkgs.nixlore.dev>
In-Reply-To: <215561.patch.d58c684ecfcf@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.patch.d58c684ecfcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1195584462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
> @@ -17,10 +19,35 @@ faust.wrapWithBuildEnv {
> [...]
>      alsa-lib
>      which
>    ];
>  
> +  dontWrapQtApps = true;
> +
> +  # Wrap the binary coming out of the the compilation script, so it knows QT_PLUGIN_PATH
> +  wrapBinary = writeText "wrapBinary" ''

```suggestion
  wrapBinary = ''
```
