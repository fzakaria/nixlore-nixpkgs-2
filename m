From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: add deterministic-uname to moduleBuildDependencies
Date: Fri, 13 Jan 2023 20:04:18 +0000
Message-ID: <210569.rc1069970764@nixpkgs.nixlore.dev>
In-Reply-To: <210569.patch.221ef67e1c12@nixpkgs.nixlore.dev>
References: <210569@nixpkgs.nixlore.dev> <210569.patch.221ef67e1c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210569#discussion_r1069970764
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -57,8 +57,12 @@ let
>      hasAttr getAttr optional optionals optionalString optionalAttrs maintainers platforms;
>  
>    # Dependencies that are required to build kernel modules
> -  moduleBuildDependencies = [ perl libelf ]
> -    ++ optional (lib.versionAtLeast version "5.13") zstd;
> +  moduleBuildDependencies = [

Are these nativeBuildDependencies or buildDependencies?
