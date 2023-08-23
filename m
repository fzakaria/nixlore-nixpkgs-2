From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Wed, 23 Aug 2023 12:53:27 +0000
Message-ID: <250963.rc1302971480@nixpkgs.nixlore.dev>
In-Reply-To: <250963.rc1302948152@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.rc1302948152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1302971480
X-GitHub-Login: xworld21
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

> It's not possible to have actual multi-output-derivations where just some outputs have a fixed hash, right?

Nope! The error message is exactly along the lines of "fixed hash multi-output is not supported", so that approach is not possible.

I was hoping the `.all` attribute would be enough, but the builder is very literal when it receives a derivation: it builds what the derivation says to build and ignores any instruction in `passthru` (rightfully so, unfortunately).
