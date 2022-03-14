From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 0.9.0 -> 1.0.0
Date: Mon, 14 Mar 2022 17:34:57 +0000
Message-ID: <163695.rc826214451@nixpkgs.nixlore.dev>
In-Reply-To: <163695.patch.c281c1e4e96a@nixpkgs.nixlore.dev>
References: <163695@nixpkgs.nixlore.dev> <163695.patch.c281c1e4e96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163695#discussion_r826214451
X-GitHub-Login: ajs124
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

Won't this be overwritten during build? Or maybe I'm reading the diff in `makefiles.patch` wrong…

Sorry that this is such a mess, I couldn't come up with a better solution, at the time.
