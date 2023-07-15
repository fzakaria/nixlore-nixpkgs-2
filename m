From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.mingwW64.windows.mcfgthreads: add gcc13 compatible version
Date: Sat, 15 Jul 2023 07:09:47 +0000
Message-ID: <236598.rc1264348825@nixpkgs.nixlore.dev>
In-Reply-To: <236598.rc1263310665@nixpkgs.nixlore.dev>
References: <236598@nixpkgs.nixlore.dev> <236598.rc1263310665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236598#discussion_r1264348825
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

I'm not asking for permission to revert this, I'm asking you to stop doing it.

When you duplicate code like this, eventually either:

1. Somebody will change one copy and forget to change the other.
2. Somebody will deliberately change only one, but leave no explanation of why they didn't change the other.

Either way, if the duplication hasn't been noticed before one of these happens, we don't know *which* of them happened.
