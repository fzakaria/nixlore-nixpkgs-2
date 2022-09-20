From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages: use findutils from buildPackages in hooks
Date: Tue, 20 Sep 2022 16:37:18 +0000
Message-ID: <189603.rc975592801@nixpkgs.nixlore.dev>
In-Reply-To: <189603.rc975270337@nixpkgs.nixlore.dev>
References: <189603@nixpkgs.nixlore.dev> <189603.rc975270337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189603#discussion_r975592801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -107,7 +106,7 @@ in rec {
>        };
>      } ./python-imports-check-hook.sh) {};
>  
> -  pythonNamespacesHook = callPackage ({}:
> +  pythonNamespacesHook = callPackage ({ findutils }:
>      makeSetupHook {
>        name = "python-namespaces-hook.sh";

not necessary, please undo this change. findutils is already substituted below
