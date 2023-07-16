From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.mingwW64.windows.mcfgthreads: add gcc13 compatible version
Date: Sun, 16 Jul 2023 11:44:19 +0000
Message-ID: <236598.rc1264667967@nixpkgs.nixlore.dev>
In-Reply-To: <236598.rc1263310665@nixpkgs.nixlore.dev>
References: <236598@nixpkgs.nixlore.dev> <236598.rc1263310665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236598#discussion_r1264667967
X-GitHub-Login: domenkozar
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

@trofi please reconsider your decision, I don't think @amjoseph-nixpkgs has any ill intentions.

I know that it can be frustrating when higher standards for code are asked.

We all struggle between perfect and shipping, but let's leave the room for discussions.
