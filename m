From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: force X86_AMD_PSTATE
Date: Fri, 04 Nov 2022 11:34:08 +0000
Message-ID: <199500.rc1013909552@nixpkgs.nixlore.dev>
In-Reply-To: <199500.patch.ebb82d58f631@nixpkgs.nixlore.dev>
References: <199500@nixpkgs.nixlore.dev> <199500.patch.ebb82d58f631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199500#discussion_r1013909552
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -27,7 +27,7 @@ let
>  
>      structuredExtraConfig = with lib.kernel; {
>        # AMD P-state driver
> -      X86_AMD_PSTATE = yes;
> +      X86_AMD_PSTATE = lib.mkImageMediaOverride yes;

This isn't an image media, so just use `mkOverride` directly

```suggestion
      X86_AMD_PSTATE = lib.mkOverride 60 yes;
```
