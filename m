From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Tue, 05 Sep 2023 16:10:46 +0000
Message-ID: <227818.rc1316123360@nixpkgs.nixlore.dev>
In-Reply-To: <227818@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#discussion_r1316123360
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -97,11 +97,12 @@ in {
> [...]
> -  pythonNamespacesHook = callPackage ({ makePythonHook, findutils }:
> +  pythonNamespacesHook = callPackage ({ makePythonHook, buildPackages }:
>      makePythonHook {
>        name = "python-namespaces-hook.sh";
>        substitutions = {
> -        inherit pythonSitePackages findutils;
> +        inherit pythonSitePackages;
> +        findutils = buildPackages.findutils;

should be unneeded since https://github.com/NixOS/nixpkgs/pull/245475
