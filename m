From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscreenshot: 1.0 -> unstable-2021-10-18
Date: Sat, 19 Aug 2023 21:33:46 +0000
Message-ID: <247997.rc1299270608@nixpkgs.nixlore.dev>
In-Reply-To: <247997.patch.3c6eecb8719e@nixpkgs.nixlore.dev>
References: <247997@nixpkgs.nixlore.dev> <247997.patch.3c6eecb8719e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247997#discussion_r1299270608
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qscreenshot/default.nix b/pkgs/applications/graphics/qscreenshot/default.nix
> @@ -1,23 +1,34 @@
> [...]
> -    ++ lib.optional stdenv.isDarwin Carbon;
> -
> -  # Remove carriage returns that cause /bin/sh to abort
> -  preConfigure = ''
> -    dos2unix configure
> -    sed -i "s|lrelease-qt4|lrelease|" src/src.pro
> -  '';
> +  preConfigure = "cd qScreenshot";

```suggestion
  sourceRoot = "${src.name}/qScreenshot/";
```
