From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Tue, 06 Dec 2022 08:19:11 +0000
Message-ID: <199830.rc1040632092@nixpkgs.nixlore.dev>
In-Reply-To: <199830.rc1040278333@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev> <199830.rc1040278333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#discussion_r1040632092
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

Didn't know about `aliases.nix`, thanks! Just moved it here.

And, well, I don't know -- libbpf_1 is in the latest release so I feel there should be a small window where people can keep using either libbpf_1 or libbpf to convert (it won't simplify backports to stable, but it'll simplify the life of anyone who wants to support both the latest stable and unstable). Once we have a release where libbpf is libbpf_1 we can then remove the old one (or now looking at aliases I guess making it throw)
With that said libbpf users is a small world, since Sascha is ok I'm not aware of anyone else who'd use it. As said previously, happy to remove it if asked again, I just wanted to make clear why I added it in the first place first.
