From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages: use findutils from buildPackages in hooks
Date: Fri, 23 Sep 2022 14:05:03 +0000
Message-ID: <189603.rc978712120@nixpkgs.nixlore.dev>
In-Reply-To: <189603.rc975593790@nixpkgs.nixlore.dev>
References: <189603@nixpkgs.nixlore.dev> <189603.rc975593790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189603#discussion_r978712120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -107,9 +106,10 @@ in rec {
>        };
>      } ./python-imports-check-hook.sh) {};
>  
> -  pythonNamespacesHook = callPackage ({}:
> +  pythonNamespacesHook = callPackage ({ findutils }:
>      makeSetupHook {
>        name = "python-namespaces-hook.sh";
> +      deps = [ findutils ];

See also https://github.com/NixOS/nixpkgs/pull/192624
