From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 20:39:22 +0000
Message-ID: <251434.rc1306130654@nixpkgs.nixlore.dev>
In-Reply-To: <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306130654
X-GitHub-Login: apfelkuchen6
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

There might be valid reasons to use one of the disallowed packages as a build input, for example if one wants to use a tex engine (without a preloaded format), so failing eval for this might be a little harsh? 

On the other side, such valid uses should be extremele rare, and the restriction could still be removed once such a use case emerges.
