From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: add libpcap to library path
Date: Tue, 28 Sep 2021 18:44:17 +0000
Message-ID: <139787.rc717867427@nixpkgs.nixlore.dev>
In-Reply-To: <139787.patch.69a4781a1b1e@nixpkgs.nixlore.dev>
References: <139787@nixpkgs.nixlore.dev> <139787.patch.69a4781a1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139787#discussion_r717867427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/melonDS/default.nix b/pkgs/misc/emulators/melonDS/default.nix
> @@ -26,12 +26,13 @@ mkDerivation rec {
> [...]
>      libarchive
> -    libpcap
>      libslirp
>      qtbase
>      SDL2
>    ];
>  
> +  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${libpcap}/lib" ];

```suggestion
  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibPath [ libpcap ]}" ];
```
