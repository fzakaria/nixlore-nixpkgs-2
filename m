From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfred,batctl: don't override PKG_CONFIG
Date: Sun, 18 Jun 2023 01:15:08 +0000
Message-ID: <238336.rc1233169528@nixpkgs.nixlore.dev>
In-Reply-To: <238336.patch.7e3053b53447@nixpkgs.nixlore.dev>
References: <238336@nixpkgs.nixlore.dev> <238336.patch.7e3053b53447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238336#discussion_r1233169528
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/batman-adv/alfred.nix b/pkgs/os-specific/linux/batman-adv/alfred.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ gpsd libcap libnl ];
>  
>    preBuild = ''
> -    makeFlags="PREFIX=$out PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
> +    makeFlags="PREFIX=$out PKG_CONFIG=${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"

```suggestion
    makeFlags="PREFIX=$out PKG_CONFIG=$PKG_CONFIG"
```
apply to both
