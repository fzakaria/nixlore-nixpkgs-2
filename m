From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Tue, 22 Aug 2023 12:07:26 +0000
Message-ID: <250416.rc1301543502@nixpkgs.nixlore.dev>
In-Reply-To: <250416.rc1301531712@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.rc1301531712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1301543502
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

...or we do @apfelkuchen6's `applyOverScope` trick:
https://github.com/NixOS/nixpkgs/pull/250626/commits/13e78086cee9dbfb1d9dcb531cbbaf899987c52c#diff-78dd1e8609118bb30c483b837f017110017218a9b7c388887a9c0ed0aa823f36R162-R176
