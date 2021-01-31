From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 03:03:38 +0000
Message-ID: <111375.rc567356177@nixpkgs.nixlore.dev>
In-Reply-To: <111375.patch.c67f9d2935ca@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev> <111375.patch.c67f9d2935ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#discussion_r567356177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -21,6 +21,13 @@ let
>    buildKernel = any (n: n == configFile) [ "kernel" "all" ];
>    buildUser = any (n: n == configFile) [ "user" "all" ];
>  
> +  # remove this patch at the next ZFS release
> +  reapplyPathSanitizerPatch = fetchpatch {
> +    url =
> +      "https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch";

```suggestion
    url = "https://github.com/openzfs/zfs/commit/03f036cbccdd8699f5fe8540ef317595a35bceb8.patch";
```
