From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 19:26:25 +0000
Message-ID: <131258.rc676035645@nixpkgs.nixlore.dev>
In-Reply-To: <131258.patch.9adcb3a2ab32@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.patch.9adcb3a2ab32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r676035645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -22,6 +21,7 @@ python3.pkgs.buildPythonApplication rec {
>    nativeBuildInputs = [ installShellFiles pandoc ];
>    propagatedBuildInputs = with python3.pkgs; [ click ];
>    checkInputs = with python3.pkgs; [ flake8 mypy pylint ];
> +  makeWrapperArgs = ["--prefix" "PATH" ":" (lib.makeBinPath [ apksigner ])];

```suggestion
  makeWrapperArgs = [ "--prefix" "PATH" ":" "${lib.makeBinPath [ apksigner ]}" ];
```
