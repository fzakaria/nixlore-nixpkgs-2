From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:33:27 +0000
Message-ID: <244706.rc1272904889@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272904889
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -88,14 +98,16 @@ let
> [...]
>  
>  assert lib.versionOlder version "5.8" -> libelf != null;
>  assert lib.versionAtLeast version "5.8" -> elfutils != null;
>  
> +# An kernel image target must be explicit as we cannot learn it
> +# from the defaults in the different Makefile.
> +assert kernelTarget != null || installTargets != [];
> +

```suggestion
```

I'm not sure what situation this `assert` was meant to catch.
