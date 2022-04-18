From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Mon, 18 Apr 2022 12:37:09 +0000
Message-ID: <169080.rc852089323@nixpkgs.nixlore.dev>
In-Reply-To: <169080.patch.804ee6ef179b@nixpkgs.nixlore.dev>
References: <169080@nixpkgs.nixlore.dev> <169080.patch.804ee6ef179b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169080#discussion_r852089323
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -299,7 +302,12 @@ in (buildEnv {
> [...]
>      fi
>    ''
> -    + bin.cleanBrokenLinks
> +    + bin.cleanBrokenLinks +
> +  # Get rid of all log files. They are not needed, but take up space
> +  # and render the build unreproducible by their embedded timestamps.
> +  ''
> +    find $out -name '*.log' -delete

```suggestion
    find "$TEXMFSYSVAR/web2c" -name '*.log' -delete
```
Merely as precaution.
