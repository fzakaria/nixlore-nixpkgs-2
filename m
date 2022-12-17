From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 22:09:33 +0000
Message-ID: <206179.rc1051489910@nixpkgs.nixlore.dev>
In-Reply-To: <206179@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051489910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -131,8 +141,20 @@ rec {
> [...]
> +      in
> +          if globalSection then
> +            lib.generators.toINIWithGlobalSection genArgs {
> +              globalSection = filterSections false;
> +              sections = filterSections true;
> +            }
> +          else
> +            lib.generators.toINI genArgs transformedValue;

```suggestion
      in
        if globalSection then
          lib.generators.toINIWithGlobalSection genArgs {
            globalSection = filterSections false;
            sections = filterSections true;
          }
        else
          lib.generators.toINI genArgs transformedValue;
```
