From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Tue, 06 Dec 2022 08:04:27 +0000
Message-ID: <199830.rc1040619422@nixpkgs.nixlore.dev>
In-Reply-To: <199830.rc1040278333@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev> <199830.rc1040278333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#discussion_r1040619422
X-GitHub-Login: vcunat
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

If it's a deprecated backward-compatibility alias, it should be in `aliases.nix`.
