From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocm-related: build documentation by default
Date: Sun, 27 Nov 2022 21:16:30 +0000
Message-ID: <203301.rc1033010836@nixpkgs.nixlore.dev>
In-Reply-To: <203301.patch.37c997f05a02@nixpkgs.nixlore.dev>
References: <203301@nixpkgs.nixlore.dev> <203301.patch.37c997f05a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203301#discussion_r1033010836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -36,15 +35,11 @@
> [...]
> -assert buildDocs -> sphinx != null;
> -assert buildDocs -> python3Packages != null;
>  assert buildTests -> zlib != null;
>  assert fetchKDBs -> fetchurl != null;
>  
>  let
> -  latex = lib.optionalAttrs buildDocs (texlive.combine {
> +  latex = (texlive.combine {

```suggestion
  latex = texlive.combine {
```
