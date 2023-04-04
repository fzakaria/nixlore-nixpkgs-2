From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:46:32 +0000
Message-ID: <223664.rc1157516752@nixpkgs.nixlore.dev>
In-Reply-To: <223664.r1371357307@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.r1371357307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157516752
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
> @@ -0,0 +1,39 @@
> [...]
> +)
> +
> +loaded_libraries = [x.path for x in psutil.Process(os.getpid()).memory_maps()]
> +loaded_libraries = [x for x in loaded_libraries if "libstdc++" in x]
> +
> +assert loaded_libraries, "Didn't load either version of libstdc++"
> +
> +assert all(x.startswith(expected_libstdcxx_root) for x in loaded_libraries), (

IIUC this code path has already failed the test, so it seems a bit awkward to have `assert`s here. what is the purpose of `assert` if we already failed the test?
