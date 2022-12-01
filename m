From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Thu, 01 Dec 2022 02:10:51 +0000
Message-ID: <189078.rc1036624679@nixpkgs.nixlore.dev>
In-Reply-To: <189078.patch.d54760e57f2a@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev> <189078.patch.d54760e57f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#discussion_r1036624679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16483,9 +16485,14 @@ with pkgs;
> [...]
> +    libbpf = libbpf_1;
> +    llvmPackages = pkgs.llvmPackages_14;
>    };
>  
> -  bpftrace = callPackage ../os-specific/linux/bpftrace { };
> +  bpftrace = callPackage ../os-specific/linux/bpftrace {
> +    libbpf = libbpf_1;
> +    llvmPackages = pkgs.llvmPackages_14;

```suggestion
    llvmPackages = llvmPackages_14;
```
