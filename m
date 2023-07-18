From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfred,batctl: fix cross compilation
Date: Tue, 18 Jul 2023 01:47:01 +0000
Message-ID: <244065.rc1266083695@nixpkgs.nixlore.dev>
In-Reply-To: <244065.patch.80d40d594a4d@nixpkgs.nixlore.dev>
References: <244065@nixpkgs.nixlore.dev> <244065.patch.80d40d594a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244065#discussion_r1266083695
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/batman-adv/alfred.nix b/pkgs/os-specific/linux/batman-adv/alfred.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ gpsd libcap libnl ];
>  
>    preBuild = ''
> -    makeFlags="PREFIX=$out PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
> +    makeFlags="PREFIX=$out"
>    '';

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
