From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciao: mark as broken on darwin
Date: Sat, 18 Dec 2021 16:36:32 +0000
Message-ID: <151210.rc771842496@nixpkgs.nixlore.dev>
In-Reply-To: <151210.patch.80a692e269fc@nixpkgs.nixlore.dev>
References: <151210@nixpkgs.nixlore.dev> <151210.patch.80a692e269fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151210#discussion_r771842496
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ciao/default.nix b/pkgs/development/compilers/ciao/default.nix
> @@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21;
>      maintainers = with maintainers; [ suhr ];
>      platforms = platforms.unix;
> +    break = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/ciao.x86_64-darwin

did you mean broken instead of break ?
```suggestion
    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/ciao.x86_64-darwin
```
