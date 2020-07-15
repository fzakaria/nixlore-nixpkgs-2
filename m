From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.2.1 -> 3.6.1
Date: Wed, 15 Jul 2020 12:06:01 +0000
Message-ID: <93165.rc455000623@nixpkgs.nixlore.dev>
In-Reply-To: <93165.rc454892003@nixpkgs.nixlore.dev>
References: <93165@nixpkgs.nixlore.dev> <93165.rc454892003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93165#discussion_r455000623
X-GitHub-Login: jbedo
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

Thanks, edited.
