From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages: separate build phases
Date: Sun, 30 Apr 2023 23:51:58 +0000
Message-ID: <229191.rc1181319031@nixpkgs.nixlore.dev>
In-Reply-To: <229191.patch.5102f0a78d71@nixpkgs.nixlore.dev>
References: <229191@nixpkgs.nixlore.dev> <229191.patch.5102f0a78d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229191#discussion_r1181319031
X-GitHub-Login: Et7f3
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

Add a lib.shellEscape somewhere ?
