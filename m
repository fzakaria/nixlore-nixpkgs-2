From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fix private fetching via netrc
Date: Thu, 05 Oct 2023 21:06:42 +0000
Message-ID: <259177.rc1347975169@nixpkgs.nixlore.dev>
In-Reply-To: <259177.patch.9a2b72105901@nixpkgs.nixlore.dev>
References: <259177@nixpkgs.nixlore.dev> <259177.patch.9a2b72105901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259177#discussion_r1347975169
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -417,6 +417,7 @@ fi
>  tmpHomePath="$(mktemp -d "${TMPDIR:-/tmp}/nix-prefetch-git-tmp-home-XXXXXXXXXX")"
>  exit_handlers+=(remove_tmpHomePath)
>  HOME="$tmpHomePath"
> +ln -s /build/.netrc "$HOME/"

Maybe use $NIX_BUILD_TOP or something here, instead of hardcoding /build?
