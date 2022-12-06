From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Tue, 06 Dec 2022 01:01:42 +0000
Message-ID: <199830.rc1040278333@nixpkgs.nixlore.dev>
In-Reply-To: <199830.patch.6fa853a7fa9a@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev> <199830.patch.6fa853a7fa9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#discussion_r1040278333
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

```suggestion
```

I don't think we need t keep that alias if we remove all of them from the tree in this PR.

Also 21.11 release is over and if we don't backport this we can have a breaking change.
