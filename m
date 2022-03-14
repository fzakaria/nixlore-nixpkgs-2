From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 0.9.0 -> 1.0.0
Date: Mon, 14 Mar 2022 19:05:16 +0000
Message-ID: <163695.rc826288976@nixpkgs.nixlore.dev>
In-Reply-To: <163695.rc826214451@nixpkgs.nixlore.dev>
References: <163695@nixpkgs.nixlore.dev> <163695.rc826214451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163695#discussion_r826288976
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/proxysql/default.nix b/pkgs/servers/sql/proxysql/default.nix
> @@ -123,8 +121,9 @@ stdenv.mkDerivation rec {
>      ln -s ${nlohmann_json.src}/single_include/nlohmann/json.hpp .
>      popd
>  
> -    pushd prometheus-cpp/prometheus-cpp/3rdparty
> -    replace_dep . "${civetweb.src}" civetweb
> +    pushd prometheus-cpp
> +    tar xf v0.9.0.tar.gz

Done in [`90a50ca` (#163695)](https://github.com/NixOS/nixpkgs/pull/163695/commits/90a50caa4e439e4c9fe9e6cb098d0556abdc7720). It seems to work (build succeeds at the very least).
