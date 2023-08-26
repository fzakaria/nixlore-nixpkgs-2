From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Sat, 26 Aug 2023 12:08:07 +0000
Message-ID: <251434.rc1306429273@nixpkgs.nixlore.dev>
In-Reply-To: <251434.rc1306130654@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.rc1306130654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306429273
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -202,5 +219,51 @@ let
> [...]
> +  # for clarity, emit error also if the package itself provides formats
> +  disallowedAsBuildInput = hasEnabledFormats args
> +    || lib.any (p: ! p.allowedAsBuildInput or true || p.hasHyphens or false) transitiveDeps;
> +
> +  # add tex folders to TEXMFAUXTREES, OSFONTDIR (for luaotfload)
> +  dev = let container =
> +    if disallowedAsBuildInput then
> +      builtins.throw "The TeX Live package '${pname}' and/or its dependencies cannot be used as a build input. Please add '${pname}' to texlive.combine instead."

> for example if one wants to use a tex engine (without a preloaded format), so failing eval for this might be a little harsh?

Expanding on this: if you launch `pdftex` from `texlive.bin.core`, it will try calling `mktexfmt` in user mode (i.e. output in `~/.texlive2022/...`), which then reads `fmtutil.cnf` and fails because `pdftex` is disabled. This is without getting into the `texlinks` side of the equation.

The solution would be an environment hook to `texlive.combine` that inspects the other build inputs for engines, generates a custom `fmtutil.cnf`, and runs `texlinks` on a temporary folder added in PATH... too much work I suspect!

PS: actually, one can override the error by specifying the output `texlive.__pkgs.FORMAT.out`.
