From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod-rt: init at 5.13.1
Date: Sat, 21 Aug 2021 17:58:23 +0000
Message-ID: <133511.rc693383333@nixpkgs.nixlore.dev>
In-Reply-To: <133511.patch.52258d54114a@nixpkgs.nixlore.dev>
References: <133511@nixpkgs.nixlore.dev> <133511.patch.52258d54114a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133511#discussion_r693383333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
> @@ -1,9 +1,9 @@
> [...]
> +{ lib, stdenv, buildLinux, fetchFromGitHub, realtime ? false, ... } @ args:
>  
>  let
> -  version = "5.13.12";
> +  version = if !realtime then "5.13.12" else "5.13.1";
>    release = "1";
> -  suffix = "xanmod${release}-cacule";
> +  suffix = if !realtime then "xanmod${release}-cacule" else "rt${release}-xanmod${release}";

That is not exactly what I had in mind. I think boost and php are good examples for packages which share common files. By using inputs for different things and supplying them at a common place we can avoid the if else around the file and still re-use common parts.
