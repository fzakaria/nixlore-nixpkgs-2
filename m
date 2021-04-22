From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 22:03:34 +0000
Message-ID: <119922.rc618766931@nixpkgs.nixlore.dev>
In-Reply-To: <119922.patch.e4b05fbf47cf@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.patch.e4b05fbf47cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618766931
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -115,30 +135,33 @@ let
> [...]
> -    extraPaths = [ make.src ] ++ make.extraPaths;
> +    extraPaths = with self; [ make.src ] ++ make.extraPaths;
>    };
>  
> -  compat = if stdenv.hostPlatform.isNetBSD then stdenv else mkDerivation rec {
> +  compat = if stdenvNoCC.hostPlatform.isNetBSD then stdenvNoCC else mkDerivation (let
> +    version = "8.0";
> +    commonDeps = [ zlib ];

I don't think I understand why we need zlib in both sets of dependencies.  The manual says "If the dependency doesn’t care about the target platform (i.e. isn’t a compiler or similar tool), put it here [in `nativeBuildInputs`]".
