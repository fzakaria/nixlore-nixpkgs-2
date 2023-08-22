From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddOpenGLRunpathHook: don't skip shared libraries
Date: Tue, 22 Aug 2023 19:15:52 +0000
Message-ID: <250639.rc1302088133@nixpkgs.nixlore.dev>
In-Reply-To: <250639.rc1300796218@nixpkgs.nixlore.dev>
References: <250639@nixpkgs.nixlore.dev> <250639.rc1300796218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250639#discussion_r1302088133
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
> @@ -2,17 +2,21 @@
>  # Run addOpenGLRunpath on all dynamically linked, ELF files
>  echo "Sourcing auto-add-opengl-runpath-hook"
>  
> +elfHasDynamicSection() {
> +    patchelf --print-rpath "$1" >& /dev/null

My bad. Though I guess occasional inconsistencies are expected when there's no automation to enforce the conventions
