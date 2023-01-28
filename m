From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve error from `stdenv` when `srcs` is used with colliding directories
Date: Sat, 28 Jan 2023 18:08:18 +0000
Message-ID: <211910.rc1089786997@nixpkgs.nixlore.dev>
In-Reply-To: <211910.patch.183939da5483@nixpkgs.nixlore.dev>
References: <211910@nixpkgs.nixlore.dev> <211910.patch.183939da5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211910#discussion_r1089786997
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -995,10 +995,18 @@ _defaultUnpack() {
>  
>      if [ -d "$fn" ]; then
>  
> +        destination="$(stripHash "$fn")"

I suggest declaring `destination` as `local` at the beginning of the function to make it lexically scoped.
