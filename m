From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fix private fetching via netrc
Date: Sat, 07 Oct 2023 19:45:25 +0000
Message-ID: <259177.rc1349566586@nixpkgs.nixlore.dev>
In-Reply-To: <259177.rc1347975169@nixpkgs.nixlore.dev>
References: <259177@nixpkgs.nixlore.dev> <259177.rc1347975169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259177#discussion_r1349566586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -417,6 +417,7 @@ fi
>  tmpHomePath="$(mktemp -d "${TMPDIR:-/tmp}/nix-prefetch-git-tmp-home-XXXXXXXXXX")"
>  exit_handlers+=(remove_tmpHomePath)
>  HOME="$tmpHomePath"
> +ln -s /build/.netrc "$HOME/"

Good catch! This was more of a proposal to move this into the right direction.
