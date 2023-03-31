From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: fix cross compilation, set strictDeps
Date: Fri, 31 Mar 2023 01:03:46 +0000
Message-ID: <223906.rc1153919497@nixpkgs.nixlore.dev>
In-Reply-To: <223906.rc1153702784@nixpkgs.nixlore.dev>
References: <223906@nixpkgs.nixlore.dev> <223906.rc1153702784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223906#discussion_r1153919497
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -49,6 +50,12 @@ stdenv.mkDerivation rec {
>      ./installed-tests-path.patch
>    ];
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    pkg-config
> +  ];

> And `pkg-config` is indeed prefixed just as compilers do, and it does has a concept of targets.

Ah, so it does! Not sure how I misread the build log the first time

Ignore me, I'm dumb :)
