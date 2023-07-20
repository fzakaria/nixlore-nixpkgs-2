From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxManualConfig: install GDB scripts
Date: Thu, 20 Jul 2023 04:10:18 +0000
Message-ID: <221707.rc1268912178@nixpkgs.nixlore.dev>
In-Reply-To: <221707.patch.d57568fcad7e@nixpkgs.nixlore.dev>
References: <221707@nixpkgs.nixlore.dev> <221707.patch.d57568fcad7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221707#discussion_r1268912178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -185,12 +198,14 @@ let
>        '';
>  
>        buildFlags = [
> +        "DTC_FLAGS=-@"
>          "KBUILD_BUILD_VERSION=1-NixOS"
> -        kernelConf.target
> -        "vmlinux"  # for "perf" and things like that
> -      ] ++ optional isModular "modules"

This PR inadvertently destroyed the ability to build a kernel without the modules, which is a *much* faster build.
