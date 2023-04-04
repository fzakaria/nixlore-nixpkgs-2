From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:21:12 +0000
Message-ID: <223664.rc1157553673@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157517775@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157517775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157553673
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
> @@ -0,0 +1,39 @@
> [...]
> +print(
> +    "python-imports-check-load-libstdcxx doesn't fail the naive forward"
> +    " compatibility test, it probably needs to be updated.",
> +    file=sys.stderr,
> +)
> +
> +loaded_libraries = [x.path for x in psutil.Process(os.getpid()).memory_maps()]
> +loaded_libraries = [x for x in loaded_libraries if "libstdc++" in x]

Someone doesn't like mutations?
