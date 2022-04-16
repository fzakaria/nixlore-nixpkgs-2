From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Sat, 16 Apr 2022 11:59:23 +0000
Message-ID: <168908.rc851620486@nixpkgs.nixlore.dev>
In-Reply-To: <168908.patch.6b2691d7ce0e@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev> <168908.patch.6b2691d7ce0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#discussion_r851620486
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
> @@ -1,7 +1,9 @@
> -{ javaVersion
> +{ config
>  , defaultVersion
> +, javaVersion
>  , platforms
> -, config
> +, forceUpdate ? false
> +, sourcesPath ? ./graalvm${javaVersion}-ce-sources.json

This works locally but not on ofborg, so I can only assume it is because this is something introduced in the newer versions of nix and ofborg is using an older one. Or vice-versa.

Going back to the older (but uglier) concatenation of path + string.
