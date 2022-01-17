From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Mon, 17 Jan 2022 19:18:30 +0000
Message-ID: <150239.rc786249557@nixpkgs.nixlore.dev>
In-Reply-To: <150239.patch.daee75e5b32a@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev> <150239.patch.daee75e5b32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#discussion_r786249557
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/tree-sitter-langs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/tree-sitter-langs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    installPhase = ''
> +      install -d $out/langs/bin
> +      echo -n $version > $out/langs/bin/BUNDLE-VERSION
> +      install -m444 * $out/langs/bin
> +    '';
> +  };
> +in melpaBuild rec {

nit: `rec` not needed here
```suggestion
in melpaBuild {
```
