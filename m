From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Mar 2023 23:38:09 +0000
Message-ID: <209870.rc1133343154@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1133343154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -273,4 +273,45 @@ in
> [...]
> +          stdenv = overrideCC stdenv (wrapCCWith {
> +            cc = stdenv.cc;
> +          });
> +        }).overrideAttrs(_: {
> +          NIX_OUTPATH_USED_AS_RANDOM_SEED = stdenv.cc.cc.out;
> +        });
> +    in stdenv.mkDerivation {
> +      name = "gcc-stageCompare";

```suggestion
      pname = "gcc-stageCompare";
```
