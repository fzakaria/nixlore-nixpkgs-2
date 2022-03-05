From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Sat, 05 Mar 2022 15:19:05 +0000
Message-ID: <161773.rc820115208@nixpkgs.nixlore.dev>
In-Reply-To: <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820115208
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +in
> +let
> +  fillVariant = variant@{version, suffix, ...}: variant // {
> +    modDirVersion = "${version}-${suffix}";
> +    branch = lib.versions.majorMinor version + "/master";
> +  };
> +  zenKernels = variant@{version, modDirVersion, sha256, branch, isLqx, ...}: buildLinux (args // {

```suggestion
  zenKernelFor = { version, sha256, isLqx }: buildLinux (args // {
```
