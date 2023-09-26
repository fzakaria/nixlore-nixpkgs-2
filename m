From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 26 Sep 2023 21:23:18 +0000
Message-ID: <250805.rc1337798917@nixpkgs.nixlore.dev>
In-Reply-To: <250805.rc1337630272@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.rc1337630272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1337798917
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5427,6 +5427,7 @@ with pkgs;
>  
>    # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
>    texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
> +  inherit (texlive.schemes) texliveBasic texliveContext texliveFull texliveGust texliveInfraonly texliveMedium texliveMinimal texliveSmall texliveTetex;

Do you mean why `texliveBasic` instead of `texliveSchemeBasic`? I think I was just parroting `python3Full`.

Come to think of it, Debian uses `texlive-full`, Fedora uses `texlive-scheme-full`. Our combined yielded `texlive-combined-full`. So no particular reason, really. Although if we do multiple years, `texlive2023SchemeFull` gets long.

Sidenote, `name` is always `texlive-env-2022` (should be `texlive-2022-env` actually!). Requested packages get listed in `meta.longDescription`.

(I suppose we agree that top level schemes is better than the current `callPackage { texLive = texlive.combined.scheme-small; }` approach. I'd rather have packages work like `asymptote` in this PR.)
