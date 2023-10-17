From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Tue, 17 Oct 2023 22:38:23 +0000
Message-ID: <258328.rc1362891026@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1355354497@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1355354497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1362891026
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -170,70 +81,86 @@ buildPythonPackage {
> [...]
>  
> -  propagatedBuildInputs = [
> -    filelock
> -  ];
> +  propagatedBuildInputs = [ filelock ];
> +
> +  postPatch = let
> +    # Bash was getting weird without linting,

What I think I remember is a comment from SuperSandro, but I'm failing to find it. The logic was, roughly speaking, to list attributes in the "chronological" order of when they are relevant: the first phase is unpacking the sources, so `src` goes first, and the very next thing is patching, and the very next after that is `postPatch`, and all of that happens before the configurePhase and before the build
