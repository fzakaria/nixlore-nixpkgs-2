From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 22:31:06 +0000
Message-ID: <251434.rc1306193805@nixpkgs.nixlore.dev>
In-Reply-To: <251434.rc1306130654@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.rc1306130654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306193805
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

True, one can compile formats on the side, like in the HOME folder. It's a dangerous use case (once you compile formats on your own, things get confusing) but we should make that configurable.
