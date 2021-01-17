From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Sun, 17 Jan 2021 10:17:09 +0000
Message-ID: <98865.rc559132933@nixpkgs.nixlore.dev>
In-Reply-To: <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r559132933
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17908,6 +17908,22 @@ in
> [...]
> +  # Needs a `date` and a `sha256` argument. If version differs from `linux_testing` it also needs
> +  # `extraMeta.branch` and `extraMeta.rc`.
> +  linux_next = args: with lib; callPackage ../os-specific/linux/kernel/linux-next.nix (rec {
> +    extraMeta.branch = args.extraMeta.branch or linux_testing.meta.branch;
> +    extraMeta.rc = args.extraMeta.rc or (last (splitString "-" linux_testing.version));
> +    kernelPatches = args.kernelPatches or linux_testing.kernelPatches;
> +    sha256 = args.sha256 or lib.fakeSha256;
> +    version = args.version or (

```suggestion
    extraMeta.branch = linux_testing.meta.branch;
    extraMeta.rc = last (splitString "-" linux_testing.version);
    kernelPatches = linux_testing.kernelPatches;
    sha256 = lib.fakeSha256;
    version = (
```
Since these will get overridden by `// args` anyway, we don't need the `or`s.
