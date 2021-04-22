From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 22:13:02 +0000
Message-ID: <119922.rc618771085@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618766931@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618766931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618771085
X-GitHub-Login: Ericson2314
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

Well, the manual is simplifying here :). libraries being fed tools in `depsBuildBuild` go in `nativeBuildInputs` (or `depsBuildBuild` or `depsBuildTarget`) so the second `Build` of the tool lines up with the first `Build` (`nativeBuildInputs = `depsBuildHost`) of the library.

In this case I was just going by the comment; I have no idea whether we need to run a freshly-built throwaway tool that links zlib and I suspect the answer is "no".
