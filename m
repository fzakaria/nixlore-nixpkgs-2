From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Fri, 23 Jul 2021 17:35:06 +0000
Message-ID: <131258.rc675727656@nixpkgs.nixlore.dev>
In-Reply-To: <131258.rc675711277@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.rc675711277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r675727656
X-GitHub-Login: obfusk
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

So `makeWrapperArgs = ["--prefix" "PATH" ":" (lib.makeBinPath [ apksigner ])];`?

But would that still make the commands available to the test phase?
