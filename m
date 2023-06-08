From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-5_0: 5.0.7 -> 5.0.18
Date: Thu, 08 Jun 2023 07:54:55 +0000
Message-ID: <232301.rc1222600464@nixpkgs.nixlore.dev>
In-Reply-To: <232301.patch.64bc856b5829@nixpkgs.nixlore.dev>
References: <232301@nixpkgs.nixlore.dev> <232301.patch.64bc856b5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232301#discussion_r1222600464
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
> @@ -6,22 +6,24 @@ let
> [...]
>      {
> -      version = "5.0.7";
> -      sha256 = "sha256-1PeDBZJNqJXHH/cSh2e+WR0PfS/b7XuJEzkkbrRT/gc=";
> +      version = "5.0.18";
> +      sha256 = "sha256-tvQkDBwXYRZbIuST49JJ5T9zzYe/4BQ8ul1vUGlXHxI=";
> +      patches = [ ./fix-build-with-boost-1.79-5_0-linux.patch ];
>      }
> -  else

The elseif was good: it handle netbsd https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix#L37-40 here we get an empty attr set and `variants.patches` cause a missing attribute on non-Darwin/non-Linux platforms. If you tested on such platforms and it doesn't build consider throwing to avoid eval error, if the patches is not needed consider putting an empty list instead.
