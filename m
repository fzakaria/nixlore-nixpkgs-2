From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels: patch out nvme regression on 2017ish Dell laptops
Date: Tue, 19 Sep 2023 07:14:03 +0000
Message-ID: <255824.rc1329673754@nixpkgs.nixlore.dev>
In-Reply-To: <255824.patch.9383646156d7@nixpkgs.nixlore.dev>
References: <255824@nixpkgs.nixlore.dev> <255824.patch.9383646156d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255824#discussion_r1329673754
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -19,6 +19,16 @@
>        patch = ./bridge-stp-helper.patch;
>      };
>  
> +  # Reverts the buggy commit causing https://bugzilla.kernel.org/show_bug.cgi?id=217802
> +  dell_xps_regression = {
> +    name = "dell_xps_regression";
> +    patch = fetchpatch {

For next time, don't worry about this now unless you want to:

```suggestion
    patch = fetchurl {
```

You're fetching a static file, so there's no need for normalisation and stuff.  (And it's best to avoid that where possible as what "normalised" means depends on a specific version of patchutils.)

Alternatively, if there aren't any conflicts, you could `fetchpatch` the original commit and pass `revert = true;`, which is nice and declarative.
