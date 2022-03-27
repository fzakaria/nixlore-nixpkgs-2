From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 23:23:56 +0000
Message-ID: <164646.rc835978072@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc835974148@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc835974148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835978072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -336,17 +364,46 @@ buildStdenv.mkDerivation ({
> [...]
> +  profilingPhase = lib.optionalString pgoSupport ''
> +    # Package up Firefox for profiling
> +    ./mach package
> +
> +    # Run profiling
> +    (
> +      export HOME=$TMPDIR
> +      export LLVM_PROFDATA=llvm-profdata \

Good catch! I refactored that into a subshell so I could make the expression easier to parse without leaking the environment.
