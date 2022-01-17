From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Mon, 17 Jan 2022 19:18:56 +0000
Message-ID: <150239.rc786249701@nixpkgs.nixlore.dev>
In-Reply-To: <150239.patch.00af59359fd4@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev> <150239.patch.00af59359fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#discussion_r786249701
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix b/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "emacs-tree-sitter";
> +    repo = "elisp-tree-sitter";
> +    rev = version;
> +    sha256 = "sha256-tAohHdAsy/HTFFPSNOo0UyrdolH8h0KF2ekFXuLltBE=";
> +  };
> +
> +  tsc = melpaBuild rec {

nit: `rec` not needed
```suggestion
  tsc = melpaBuild {
```
