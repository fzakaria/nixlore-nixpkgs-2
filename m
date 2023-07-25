From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:36:36 +0000
Message-ID: <244706.rc1272906216@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272906216
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -201,6 +253,10 @@ let
>    passthru = basicArgs // {
>      features = kernelFeatures;
>      inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isZen isHardened isLibre;
> +
> +    kernelTarget = if kernelTarget == null then defaultKernelTarget else kernelTarget;
> +    installTargets = if installTargets != [] then defaultKernelInstallTargets else installTargets;

```suggestion
    inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isZen isHardened isLibre kernelTarget installTargets;
```
