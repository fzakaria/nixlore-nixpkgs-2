From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.mingwW64.windows.mcfgthreads: add gcc13 compatible version
Date: Fri, 14 Jul 2023 05:34:38 +0000
Message-ID: <236598.rc1263310665@nixpkgs.nixlore.dev>
In-Reply-To: <236598.patch.c6132dcf238b@nixpkgs.nixlore.dev>
References: <236598@nixpkgs.nixlore.dev> <236598.patch.c6132dcf238b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236598#discussion_r1263310665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20803,6 +20806,14 @@ with pkgs;
> [...]
>  
> +  threadsCross_pre_gcc_13 = if stdenv.targetPlatform.isMinGW && !(stdenv.targetPlatform.useLLVM or false)
> +    then {
> +      # other possible values: win32 or posix
> +      model = "mcf";
> +      # For win32 or posix set this to null
> +      package = targetPackages.windows.mcfgthreads_pre_gcc_13 or windows.mcfgthreads_pre_gcc_13;
> +    } else { };

Please stop copy-pasting code like this.  Please.

https://github.com/NixOS/nixpkgs/pull/243394
