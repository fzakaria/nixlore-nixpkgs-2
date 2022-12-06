From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Tue, 06 Dec 2022 01:04:39 +0000
Message-ID: <199830.rc1040279939@nixpkgs.nixlore.dev>
In-Reply-To: <199830.rc1040278333@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev> <199830.rc1040278333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#discussion_r1040279939
X-GitHub-Login: martinetd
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

I think that alias is used by @saschagrunert in external repos, so my intent was to remove it after one release (so after may-ish)
It would have been better with a deprecation warning attached but I'm not quite sure how to do that?

If you prefer just removing though I don't mind either way, I'm not using this myself.
