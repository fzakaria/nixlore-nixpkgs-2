From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-5_0: 5.0.7 -> 5.0.18
Date: Fri, 09 Jun 2023 19:30:09 +0000
Message-ID: <232301.rc1224685865@nixpkgs.nixlore.dev>
In-Reply-To: <232301.patch.64bc856b5829@nixpkgs.nixlore.dev>
References: <232301@nixpkgs.nixlore.dev> <232301.patch.64bc856b5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232301#discussion_r1224685865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
> @@ -6,22 +6,24 @@ let
> [...]
> -      version = "5.0.7";
> -      sha256 = "sha256-1PeDBZJNqJXHH/cSh2e+WR0PfS/b7XuJEzkkbrRT/gc=";
> +      version = "5.0.18";
> +      sha256 = "sha256-tvQkDBwXYRZbIuST49JJ5T9zzYe/4BQ8ul1vUGlXHxI=";
> +      patches = [ ./fix-build-with-boost-1.79-5_0-linux.patch ];
>      }
> -  else
> +  else if stdenv.isDarwin then

```suggestion
  else lib.optionalAttrs stdenv.isDarwin
```
