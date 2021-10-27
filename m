From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Wed, 27 Oct 2021 18:28:39 +0000
Message-ID: <143097.rc737739686@nixpkgs.nixlore.dev>
In-Reply-To: <143097.patch.924ccbff80db@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev> <143097.patch.924ccbff80db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#discussion_r737739686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (rec {
>      sha256 = "sha256-zjCs30pBvFuzDdlV6eqnX6IWtOPesIiJ7TJDPHs7l84=";
>    };
>  
> -  patches = [ ./fix-chmod-exit-code.patch ]
> +  patches = [ ./fix-chmod-exit-code.patch ./disable-seek-hole.patch ]

```suggestion
  patches = [
    ./fix-chmod-exit-code.patch
    # see https://github.com/openzfs/zfs/issues/11900
    ./disable-seek-hole.patch
  ]
```
