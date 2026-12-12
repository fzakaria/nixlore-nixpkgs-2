From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.openexr: fix build
Date: Sat, 12 Dec 2026 20:43:19 +0000
Message-ID: <601430.rc4900531305@nixpkgs.nixlore.dev>
In-Reply-To: <601430.patch.90914ae80931@nixpkgs.nixlore.dev>
References: <601430@nixpkgs.nixlore.dev> <601430.patch.90914ae80931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601430#discussion_r4900531305
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212204319.8FHfePd2M0cg7yDCoM7ecMUjLON49F0bvxEgSipCSec@z>

> diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
> @@ -16,9 +16,9 @@ buildPythonPackage {
>    inherit (pkgs.openexr) version src;
>    pyproject = true;
>  
> +  # for some reason pythonRelaxDeps has no effect

```suggestion
  # pythonRelaxDeps does not work here, because the problematic dependencies are in build-system
```
