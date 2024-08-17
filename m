From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sat, 17 Aug 2024 13:38:56 +0000
Message-ID: <222407.rc1720778288@nixpkgs.nixlore.dev>
In-Reply-To: <222407.rc1719946898@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev> <222407.rc1719946898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#discussion_r1720778288
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -113,10 +125,14 @@ stdenv.mkDerivation ({
>    enableParallelBuilding = parallelBuild;
>  
>    postPatch = ''
> -    patchShebangs make
> +    substituteInPlace lib/wx/c_src/wxe_impl.cpp \
> +      --replace 'temp > NULL' 'temp != NULL'

Turns out this whole step isn't necessary when the earliest supported version of Erlang doesn't have this error.
