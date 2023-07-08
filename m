From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Sat, 08 Jul 2023 01:20:57 +0000
Message-ID: <220204.rc1256713670@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1256713670
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9404,6 +9404,15 @@ with pkgs;
>  
>    nodejs-slim = nodejs-slim_18;
>  
> +  # The NodeJS packages has to be build in 32bit environment if host platform is
> +  # also 32bit because it uses 32bit stubs and links against 32bit OpenSSL. The
> +  # only architecture that supports execution of 32bit is x86_64 and thus that

```suggestion
  # only architecture that generally supports execution of 32bit is x86_64 and thus that
```

IIRC AArch64 can execute AArch32 code if enabled in the kernel configuration ([Kernel support for 32-bit EL0 found in arch/arm64/Kconfig](https://cateee.net/lkddb/web-lkddb/COMPAT.html))? That seems to be CPU-dependent for ARM, though I think 32-bit can also be disabled on x86-64.
