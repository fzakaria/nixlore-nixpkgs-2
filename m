From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Wed, 23 Aug 2023 12:34:10 +0000
Message-ID: <250963.rc1302948152@nixpkgs.nixlore.dev>
In-Reply-To: <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1302948152
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -15,126 +15,192 @@
> [...]
> +  // lib.optionalAttrs (args ? formats) { inherit (args) formats; }
> +  // lib.optionalAttrs hasHyphens { inherit hasHyphens; }
> +  // lib.optionalAttrs (args ? postactionScript) { inherit (args) postactionScript; }
> +  // lib.optionalAttrs hasDocfiles { texdoc = texdoc; }
> +  // lib.optionalAttrs hasSource { texsource = texsource; }
> +  // lib.optionalAttrs hasTlpkg { tlpkg = tlpkg; }
> +  // lib.optionalAttrs hasManpages { man = man; }
> +  // lib.optionalAttrs hasInfo { info = info; };

I'd love if hydra would build all the containers automatically once this is exposed as `texlivePackages`, so we don't have problems like missing docs on the binary cache.

If the derivation contains only the bin container (or the run container if the bin container doesn't exist), and all the other containers are just passthru attributes, hydra will only touch the primary. containers. Do you have any idea how this could be achieved? It's not possible to have actual multi-output-derivations where just some outputs have a fixed hash, right?
Edit: Multi-output-fods with all outputs fixed would probably be good enough as most packages don't have binfiles
