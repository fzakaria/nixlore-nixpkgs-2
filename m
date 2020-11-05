From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 18:46:37 +0000
Message-ID: <102949.rc518281958@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.63395d4d63d6@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.63395d4d63d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518281958
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -122,6 +122,12 @@ in rec {
>        };
>      } ./python-remove-tests-dir-hook.sh) {};
>  
> +  pythonWrapExecutablesHook = callPackage ({ wrapPython }:

This hook would replace `wrapPython`, so users typically do not need to invoke `wrapPythonPrograms(In)` anymore. cc @jonringer
