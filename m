From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Fri, 23 Jul 2021 17:24:59 +0000
Message-ID: <131258.rc675721669@nixpkgs.nixlore.dev>
In-Reply-To: <131258.rc675711277@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.rc675711277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r675721669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -20,7 +19,7 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    nativeBuildInputs = [ installShellFiles pandoc ];
> -  propagatedBuildInputs = with python3.pkgs; [ click ];
> +  propagatedBuildInputs = with python3.pkgs; [ apksigner click ];

> Why not?

Because adding the binaries of `propagatedBuildInputs` to `$PATH` was rather a coincidental development than intentional.
