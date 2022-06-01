From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Wed, 01 Jun 2022 00:04:19 +0000
Message-ID: <175622.rc886220643@nixpkgs.nixlore.dev>
In-Reply-To: <175622.rc885892969@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev> <175622.rc885892969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#discussion_r886220643
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15100,7 +15100,7 @@ with pkgs;
>  
>    bump = callPackage ../development/tools/github/bump { };
>  
> -  libbpf = callPackage ../os-specific/linux/libbpf { };
> +  libbpf = linuxPackages.libbpf;

No, but as @vcunat pointed out we do not want to rebuild all packages that depend on libbpf for each kernel upgrade. libbpf itself only uses stable kernel ABI and should work regardless of the kernel version (as long as features the user tries to use are available)

(I've moved bcc out of linuxPackages because it was absolutely horrible to use, I'd rather these tools not go back in)
