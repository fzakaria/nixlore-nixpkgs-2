From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Tue, 19 Apr 2022 18:44:32 +0000
Message-ID: <169080.rc853382413@nixpkgs.nixlore.dev>
In-Reply-To: <169080.patch.804ee6ef179b@nixpkgs.nixlore.dev>
References: <169080@nixpkgs.nixlore.dev> <169080.patch.804ee6ef179b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169080#discussion_r853382413
X-GitHub-Login: xworld21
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

```suggestion
    [[ -f "$TEXMFSYSCONFIG"/web2c/updmap.cfg ]] && sort -o "$TEXMFSYSCONFIG"/web2c/updmap.cfg "$TEXMFSYSCONFIG"/web2c/updmap.cfg
```
~we don't use `texmf-config`, actually.~ Update: see comment below.
