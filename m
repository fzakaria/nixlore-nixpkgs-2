From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Fri, 06 Oct 2023 17:09:11 +0000
Message-ID: <212119.rc1348995219@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1348438176@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1348438176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1348995219
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    export HOME=$NIX_BUILD_TOP
> +  '';
> +
> +  checkFlags = [
> +    # requires network access
> +    "--skip=bpf_compiler::tests::test_generate_custom_btf"
> +
> +    # FIXME: requires dynamic link `libclang` or clang binary which are not found in check env

> Interesting. What if you set `LIBCLANG_PATH` and `PATH`, in `preCheck`? like you do in `postFixup`?

Tried exporting LIBCLANG_PATH and PATH in preCheck phase but none works.
