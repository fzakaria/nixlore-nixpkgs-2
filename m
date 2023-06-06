From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inotify-tools: add fanotify support and refactor package expression
Date: Tue, 06 Jun 2023 16:35:16 +0000
Message-ID: <233767.rc1219969026@nixpkgs.nixlore.dev>
In-Reply-To: <233767.rc1219234030@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev> <233767.rc1219234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767#discussion_r1219969026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
>    };
>  
> +  configureFlags = [
> +    (lib.enableFeature fanotifySupport "fanotify")

> For the record, it is enabled in the NixOS kernel pkgs.linuxKernel.packages.linux_latest_libre default configuration which I am using.

This would be depended on the normal kernel since libre and hardened are provided on a best effort basis and where in the past just marked broken because they where badly maintained.



> I just checked and it is seems to be actually enabled in the default common kernel configuration:

Then from my side we can just activate this. We still have the 4_14 ad 5_4 kernel https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/linux-kernels.nix though. Not sure if it is realistic that someone is using them.

> What do you think about enabling fanotifySupport by default and:

This would likely always return true since linux points to the default kernel. Also integrating nixos options into packages directly is not possible.
