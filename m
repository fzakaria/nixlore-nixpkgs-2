From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Sat, 09 Sep 2023 19:03:10 +0000
Message-ID: <253909.rc1320630938@nixpkgs.nixlore.dev>
In-Reply-To: <253909.patch.f0a5d546dd03@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.patch.f0a5d546dd03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1320630938
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39280,6 +39280,14 @@ with pkgs;
>  
>    trimal = callPackage ../applications/science/biology/trimal { };
>  
> +  trimmomatic = callPackage ../applications/science/biology/trimmomatic {
> +    # Reduce closure size
> +    jre = pkgs.jre_minimal.override {
> +      modules = [ "java.base" "java.logging" ];
> +      jdk = pkgs.jdk11_headless;

Is there any problem using JDK8 here?
