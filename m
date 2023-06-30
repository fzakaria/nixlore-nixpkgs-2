From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Fri, 30 Jun 2023 11:22:21 +0000
Message-ID: <238177.rc1247755345@nixpkgs.nixlore.dev>
In-Reply-To: <238177.rc1245808384@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev> <238177.rc1245808384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1247755345
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -4,7 +4,19 @@
>  , flutter
>  , supportsLinuxDesktop ? stdenv.hostPlatform.isLinux
>  , supportsAndroid ? stdenv.hostPlatform.isx86_64
> -, includedEngineArtifacts ? null
> +, includedEngineArtifacts ? {

I don't think it's such a big deal. Someone who chooses to configure this will probably not need half of these defaults anyway and simply choose exactly what they need without complex conditionals.
