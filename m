From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua-packages: fix eval failure when cross-compiling
Date: Thu, 14 Jul 2022 20:16:03 +0000
Message-ID: <181302.rc921535929@nixpkgs.nixlore.dev>
In-Reply-To: <181302.rc921440859@nixpkgs.nixlore.dev>
References: <181302@nixpkgs.nixlore.dev> <181302.rc921440859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181302#discussion_r921535929
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -233,7 +233,8 @@ in stdenv.mkDerivation rec {
>  
>    src = builtins.fetchTarball
>      "https://github.com/fzakaria/nixos-maven-example/archive/main.tar.gz";
> -  buildInputs = [ maven makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ maven ];

should be nativeBuildInputs "technically".
There is no cross-compiling in Java though it's just to be more correct for the graph :)
