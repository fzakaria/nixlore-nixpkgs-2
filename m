From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Thu, 25 Mar 2021 23:15:55 +0000
Message-ID: <117591.rc601897982@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r601897982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19441,6 +19446,8 @@ in
>  
>    lkl = callPackage ../applications/virtualization/lkl { };
>  
> +  inherit (callPackages ../os-specific/linux/kernel-headers { })
> +    makeLinuxHeaders;
>    inherit (callPackages ../os-specific/linux/kernel-headers { })
>      linuxHeaders;

```suggestion
  inherit (callPackages ../os-specific/linux/kernel-headers { })
    linuxHeaders makeLinuxHeaders;
```
