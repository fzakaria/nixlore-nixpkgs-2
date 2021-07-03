From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 03 Jul 2021 08:30:40 +0000
Message-ID: <127489.rc663337173@nixpkgs.nixlore.dev>
In-Reply-To: <127489.patch.6603342bb620@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.patch.6603342bb620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r663337173
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -122,23 +122,35 @@ in (buildEnv {
>    '' +
>      # now filter hyphenation patterns, in a hacky way ATM
>    (let
> -    pnames = uniqueStrings (map (p: p.pname) pkgList.splitBin.wrong);
> +    hyphens = lib.filter (p: p.hasHyphens or false) pkgList.splitBin.wrong;

```suggestion
    hyphens = lib.filter (p: p.hasHyphens or false && p.tlType == "run") pkgList.splitBin.wrong;
```
(in reply to https://github.com/NixOS/nixpkgs/pull/127489/files#r663332781)
