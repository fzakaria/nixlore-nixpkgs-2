From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Fri, 07 Jul 2023 22:45:53 +0000
Message-ID: <209451.rc1256575248@nixpkgs.nixlore.dev>
In-Reply-To: <209451.patch.b86b4c191ffb@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.patch.b86b4c191ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1256575248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit-hook-ensure-sops/default.nix b/pkgs/tools/misc/pre-commit-hook-ensure-sops/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +, fetchpatch
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```

It does not need to propagate its dependencies, since it is an application.
