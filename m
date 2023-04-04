From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:19:42 +0000
Message-ID: <223664.rc1157552135@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157523313@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157523313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157552135
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
> @@ -0,0 +1,39 @@
> [...]
> +import load_libstdcxx_old
> +import psutil
> +
> +try:
> +    import load_libstdcxx_new
> +except ImportError:
> +    print(f"python-imports-check-load-libstdcxx successfuly fails", file=sys.stderr)
> +    sys.exit(0)

> checking that imports like this one succeed?

What we want to check is that when we do such an import we'll have the new libstdc++ loaded, and not one from gcc11.

Thus the idea with appending this module to the `pythonCheckImports` is that if we have accidentally linked something against the old libstdc++, we'll fail right away and not even try reverse dependencies

For example, right now we can build jaxlib just fine, but at runtime we find it doesn't work with jax. With this module in imports check, jaxlib will fail at build time
