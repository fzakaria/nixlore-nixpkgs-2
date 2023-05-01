From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages: separate build phases
Date: Mon, 01 May 2023 10:36:15 +0000
Message-ID: <229191.rc1181505089@nixpkgs.nixlore.dev>
In-Reply-To: <229191.rc1181319031@nixpkgs.nixlore.dev>
References: <229191@nixpkgs.nixlore.dev> <229191.rc1181319031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229191#discussion_r1181505089
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
> @@ -22,6 +22,12 @@ in
>  
>    CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    chicken-install -cached -no-install ${lib.concatStringsSep " " chickenInstallFlags}

done
