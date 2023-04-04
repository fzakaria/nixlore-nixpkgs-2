From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:52:34 +0000
Message-ID: <223664.rc1157523313@nixpkgs.nixlore.dev>
In-Reply-To: <223664.r1371357307@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.r1371357307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157523313
X-GitHub-Login: samuela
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

perhaps i'm missing something, but what is the value in checking if an import fails? don't we want to be checking that imports like [this one](https://github.com/NixOS/nixpkgs/issues/221739#issuecomment-1474754347) succeed?
