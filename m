From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Sat, 23 Apr 2022 12:28:52 +0000
Message-ID: <169080.rc856887417@nixpkgs.nixlore.dev>
In-Reply-To: <169080.rc853382413@nixpkgs.nixlore.dev>
References: <169080@nixpkgs.nixlore.dev> <169080.rc853382413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169080#discussion_r856887417
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -225,14 +225,17 @@ in (buildEnv {
> [...]
>  
>      # Disable unavailable map files
>      echo y | perl `type -P updmap.pl` --sys --syncwithtrees --force
>      # Regenerate the map files (this is optional)
>      perl `type -P updmap.pl` --sys --force
>  
> +    # sort entries to improve reproducibility
> +    sort -o $out/share/texmf-config/web2c/updmap.cfg $out/share/texmf-config/web2c/updmap.cfg

Thank you! I only tested with `scheme-small` and a couple of packages. With the fix, `tests.texlive` pass.
