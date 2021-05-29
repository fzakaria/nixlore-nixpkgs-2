From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Sat, 29 May 2021 22:21:32 +0000
Message-ID: <121937.rc641990148@nixpkgs.nixlore.dev>
In-Reply-To: <121937.rc640977819@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.rc640977819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r641990148
X-GitHub-Login: ShamrockLee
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

The build phase won't start if not explicitly specified due to the lack of Makefile.
