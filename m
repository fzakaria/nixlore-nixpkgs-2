From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Wed, 07 Dec 2022 22:10:22 +0000
Message-ID: <199830.rc1042731781@nixpkgs.nixlore.dev>
In-Reply-To: <199830.rc1040278333@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev> <199830.rc1040278333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#discussion_r1042731781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16763,23 +16762,21 @@ with pkgs;
>  
>    bump = callPackage ../development/tools/github/bump { };
>  
> -  libbpf_1 = callPackage ../os-specific/linux/libbpf { };
> +  libbpf = callPackage ../os-specific/linux/libbpf { };
> +  # backwards compatibility for a while, 2022-11
> +  libbpf_1 = libbpf;

that is exactly what aliases.nix is doing. It will be reverted after the next release to a throw and then eventually is removed.
