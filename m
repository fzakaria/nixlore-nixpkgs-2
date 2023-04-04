From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:14:13 +0000
Message-ID: <223664.rc1157545476@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157501655@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157501655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157545476
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/default.nix b/pkgs/development/python-modules/python-imports-check-libstdcxx/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    ];
> +    cmakeFlags = a.cmakeFlags ++ [
> +      "-DLOAD_LIBSTDCXX_MODULE_NAME=load_libstdcxx_new"
> +    ];
> +    pythonImportsCheck = [
> +      "load_libstdcxx_new"
> +    ];
> +    EXPECTED_LIBSTDCXX = "${gcc11Stdenv.cc.cc.lib}";

Because I'm silly! And I didn't notice this because I've never actually built `loadNew`, I only used it to construct `checkFails`.

Good catch!
