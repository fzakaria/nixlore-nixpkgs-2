From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxKernels.kernels.linux_xanmod: 5.15.40 -> 5.15.43
Date: Sun, 05 Jun 2022 16:05:05 +0000
Message-ID: <175917.rc889708123@nixpkgs.nixlore.dev>
In-Reply-To: <175917.patch.58b3f6693151@nixpkgs.nixlore.dev>
References: <175917@nixpkgs.nixlore.dev> <175917.patch.58b3f6693151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175917#discussion_r889708123
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -2,15 +2,15 @@
> [...]
> -    version = "5.17.8";
> +    version = "5.18.1";
>      suffix = "xanmod1";
> -    hash = "sha256-Q8YmBeocolr6Ds2inwV299Td6/zE8RTA1SWve5ZykAs=";
> +    hash = "sha256-dqvB4F2S7cklSJ7XTUNvWVKTsZGLevOXME5lvhmfyis=";
>    };
>  
>    xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {

```suggestion
  xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
  with (lib.kernel.whenHelpers version);
```

whoops, I forgot to add this part
