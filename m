From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable libbpf if compiler-rt unsupported
Date: Thu, 20 Apr 2023 21:13:22 +0000
Message-ID: <227120.rc1173096638@nixpkgs.nixlore.dev>
In-Reply-To: <227120.patch.e38687605a66@nixpkgs.nixlore.dev>
References: <227120@nixpkgs.nixlore.dev> <227120.patch.e38687605a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227120#discussion_r1173096638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -98,6 +98,7 @@
>  , withImportd ? !stdenv.hostPlatform.isMusl
>  , withKmod ? true
>  , withLibBPF ? lib.versionAtLeast buildPackages.llvmPackages.clang.version "10.0"
> +    && buildPackages.targetPackages.llvmPackages.compiler-rt.meta.available

In general we should try to avoid `meta.available`.  Please check that this suggestion matches your intention (`llvmPackages` is still a bit mysterious to me):

```suggestion
    && lib.meta.availableOn stdenv.hostPlatform llvmPackages.compiler-rt
```

We should try to avoid `meta.available` because it is affected by impure environment variables like `NIXPKGS_ALLOW_NONSOURCE`.  It's okay for environment variables like that to cause a build to fail, but if we start switching dependencies in and out based on `meta.available` we can get builds that succeed *differently* when you flip those on.

This actually happened to me shortly after I started using `allowNonSource=false`!  It was a total nightmare to debug: https://github.com/NixOS/nixpkgs/pull/179648

Despite the similar-sounding name, `lib.meta.availableOn` doesn't have this problem.  It is unaffected by impure environment variables and `config.allowXYZ` preferences.

We should probably deprecate `meta.available`, or at least make it internal to `stdenv` where we can be sure that code using it will be careful to let it influence only the success/failure, but not the result, of a build.
