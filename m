From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: use meta.broken instead of throw when incompatible with kernel
Date: Thu, 21 Jan 2021 15:22:18 +0000
Message-ID: <109029.rc561966077@nixpkgs.nixlore.dev>
In-Reply-To: <109029.patch.aa58df5312b5@nixpkgs.nixlore.dev>
References: <109029@nixpkgs.nixlore.dev> <109029.patch.aa58df5312b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109029#discussion_r561966077
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -174,6 +168,13 @@ let
>          license = licenses.cddl;
>          platforms = platforms.linux;
>          maintainers = with maintainers; [ hmenke jcumming jonringer wizeman fpletz globin mic92 ];
> +        broken = if
> +          buildKernel && (incompatibleKernelVersion != null) && versionAtLeast kernel.version incompatibleKernelVersion

```suggestion
          buildKernel && (incompatibleKernelVersion != null) && kernel.kernelAtLeast incompatibleKernelVersion
```
