From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 17:41:06 +0000
Message-ID: <212119.rc1347775627@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1347407589@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1347407589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347775627
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    export SANDBOX=1
> +    export OUT_DIR=$(pwd)
> +    export VMLINUX_DIR=${vmlinux-headers}
> +    export BPFTOOL_DIR=${bpftool}
> +    cd ${cargoRoot}
> +  '';
> +
> +  # most tests will try creating files out of the sandbox or accessing networks

> If it is possible to control the location of the files outside the sandbox via an environment variable, like `$HOME`, maybe it'd be worth trying that out? Maybe try out something similar to [this checkFlags](https://nixos.org/manual/nixpkgs/unstable/#disabling-package-tests) to disable the tests that try to access the network.

`$HOME` has been set to pass some tests, but others require dynamic link `libclang` or clang binary which are not found in check env. I have no idea how to solve this now.

Tried exporting `LIBCLANG_PATH` and `PATH` in `preCheck` phase but none works. 

This will not become a problem at runtime since it is wrapped.
