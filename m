From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.2.1 -> 3.6.1
Date: Wed, 15 Jul 2020 08:43:21 +0000
Message-ID: <93165.rc454890505@nixpkgs.nixlore.dev>
In-Reply-To: <93165.patch.712f1ee9aac3@nixpkgs.nixlore.dev>
References: <93165@nixpkgs.nixlore.dev> <93165.patch.712f1ee9aac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93165#discussion_r454890505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -1,38 +1,41 @@
> [...]
>    };
>  
>    goPackagePath = "github.com/sylabs/singularity";
>    goDeps = ./deps.nix;
>  
> -  buildInputs = [ openssl utillinux ];
> -  nativeBuildInputs = [ removeReferencesTo which makeWrapper ];
> +  hardeningDisable = [ "fortify" ]; # causes longjmp error

Is this issue known upstream as well?
