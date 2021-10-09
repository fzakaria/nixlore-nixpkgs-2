From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Fix error when building images with many layers
Date: Sat, 09 Oct 2021 21:39:27 +0000
Message-ID: <141050.rc725540134@nixpkgs.nixlore.dev>
In-Reply-To: <141050.patch.2f5fcda32975@nixpkgs.nixlore.dev>
References: <141050@nixpkgs.nixlore.dev> <141050.patch.2f5fcda32975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141050#discussion_r725540134
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -893,11 +893,6 @@ rec {
>              imageTag="${tag}"
>            ''}
>  
> -          # convert "created" to iso format
> -          if [[ "$created" != "now" ]]; then
> -              created="$(date -Iseconds -d "$created")"
> -          fi
> -

Did you have a reason to move this code? It looks like a side effect of the refactor/re-refactor. Could you move it back and squash the commits?
