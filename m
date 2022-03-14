From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 0.9.0 -> 1.0.0
Date: Mon, 14 Mar 2022 17:42:22 +0000
Message-ID: <163695.rc826220877@nixpkgs.nixlore.dev>
In-Reply-To: <163695.rc826214451@nixpkgs.nixlore.dev>
References: <163695@nixpkgs.nixlore.dev> <163695.rc826214451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163695#discussion_r826220877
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

(Diffs on in-tree diffs are always a mess lol)

Oh, it seems you're right. I think we have 2 paths forward:

1) we could also use their civetweb vendor and just remove this entire prometheus-cpp section
2) or we could undo my diff on the `makefiles.patch` and keep this manual un`tar`ing of the archive

Do you have a preference?
