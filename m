From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.2.1 -> 3.6.1
Date: Wed, 15 Jul 2020 08:45:38 +0000
Message-ID: <93165.rc454892003@nixpkgs.nixlore.dev>
In-Reply-To: <93165.patch.712f1ee9aac3@nixpkgs.nixlore.dev>
References: <93165@nixpkgs.nixlore.dev> <93165.patch.712f1ee9aac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93165#discussion_r454892003
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -1,38 +1,41 @@
> [...]
> -  nativeBuildInputs = [ removeReferencesTo which makeWrapper ];
> +  hardeningDisable = [ "fortify" ]; # causes longjmp error
> +
> +  buildInputs = [ gpgme openssl libuuid ];
> +  nativeBuildInputs = [ removeReferencesTo utillinux which makeWrapper cryptsetup ];
>    propagatedBuildInputs = [ coreutils squashfsTools ];
>  
>    prePatch = ''

Usually we apply those in `postPatch`.
