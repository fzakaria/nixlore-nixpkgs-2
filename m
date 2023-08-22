From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Tue, 22 Aug 2023 11:56:18 +0000
Message-ID: <250416.rc1301531712@nixpkgs.nixlore.dev>
In-Reply-To: <250416.patch.628ac6ebb20a@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.patch.628ac6ebb20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1301531712
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -564,4 +570,18 @@ in
> [...]
> +# backward compatibility layer: expose packages directly under texlive, but not as derivations
> +# this cannot be done from within the scope
> +(builtins.mapAttrs
> +  # flag if manpages are present
> +  (n: p: let pWithMan = p // lib.optionalAttrs (p ? man) { texdoc = p.texdoc // { hasManpages = true; }; }; in {
> +    pkgs = builtins.concatMap (n: lib.optional (p ? ${n}) p.${n})  [ "tex" "texdoc" "texsource" "tlpkg" "out" ];
> +  })
> +  texlive.__pkgs) // texlive

The compromise here is that you cannot use `inherit (texlive.overrideScope ...) package`, so this must come after `buildEnv`.
