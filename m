From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Add man and info outputs
Date: Sat, 05 Jun 2021 23:18:16 +0000
Message-ID: <125337.rc646047435@nixpkgs.nixlore.dev>
In-Reply-To: <125337.patch.498b5e578a29@nixpkgs.nixlore.dev>
References: <125337@nixpkgs.nixlore.dev> <125337.patch.498b5e578a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125337#discussion_r646047435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -8,6 +8,7 @@
>  , useOpenSSL ? !isBootstrap, openssl
>  , useNcurses ? false, ncurses
>  , withQt5 ? false, qtbase
> +, useSphinx ? (!isBootstrap && (useNcurses || withQt5)), sphinx, texinfo

```suggestion
, buildManPages ? (!isBootstrap && (useNcurses || withQt5)), sphinx, texinfo
```

It doesn't matter with which tool they are build. The important part is that they are build IMO.
