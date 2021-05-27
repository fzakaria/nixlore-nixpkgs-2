From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Thu, 27 May 2021 21:24:31 +0000
Message-ID: <121937.rc640977819@nixpkgs.nixlore.dev>
In-Reply-To: <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r640977819
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    substituteInPlace optparse.bash \
> +      --replace sed "${librarySed}/bin/sed" \
> +      --replace awk "${libraryAwk}/bin/awk" \
> +      --replace printf "${libraryPrintf}/bin/printf"
> +'';
> +
> +  buildPhase = ''
> +    runHook preBuild

Why the empty buildPhase? Couldn't you omit the buildPhase and only use preBuildPhase?
`runHook postBuild` is also missing.
