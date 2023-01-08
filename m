From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sun, 08 Jan 2023 13:35:52 +0000
Message-ID: <209536.rc1064144224@nixpkgs.nixlore.dev>
In-Reply-To: <209536.patch.8c01b12d1821@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev> <209536.patch.8c01b12d1821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#discussion_r1064144224
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  nativeBuildInputs = [ cmake python3 ]
> +    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +
> +  buildInputs = lib.optionals (!headersOnly) [ libcxxabi ];
> +
> +  cmakeFlags = [
> +    "-DLLVM_ENABLE_RUNTIMES=libcxx"
> +    "-DLIBCXX_CXX_ABI=${lib.optionalString (!headersOnly) "system-"}libcxxabi"

```suggestion
    "-DLIBCXX_CXX_ABI=${if headersOnly then "none" else "system-libcxxabi"}"
```
`llvmPackages_15.libcxx` is failing to build on aarch64-linux

    Log
-- Adding Benchmark: vector_operations.bench.cpp
    -- ABI list file not generated for configuration aarch64-unknown-linux-gnu.libcxxabi.v1.stable.exceptions.nonew, `check-cxx-abilist` will not be available.
    -- Configuring done
    CMake Error at /build/libcxx-headers-src-15.0.6/libcxx/src/CMakeLists.txt:261 (add_custom_command):
      Error evaluating generator expression:

        $<TARGET_PROPERTY:libcxx-abi-shared,IMPORTED_LIBNAME>

      Target "libcxx-abi-shared" not found.

    CMake Error at /build/libcxx-headers-src-15.0.6/libcxx/src/CMakeLists.txt:261 (add_custom_command):
      Error evaluating generator expression:

        $<TARGET_PROPERTY:libcxx-abi-shared,IMPORTED_LIBNAME>

      Target "libcxx-abi-shared" not found.

    CMake Error at /build/libcxx-headers-src-15.0.6/libcxx/src/CMakeLists.txt:261 (add_custom_command):
      Error evaluating generator expression:

        $<TARGET_PROPERTY:libcxx-abi-shared,IMPORTED_LIBNAME>

      Target "libcxx-abi-shared" not found.

    -- Generating done
    CMake Warning:
      Manually-specified variables were not used by the project:

        BUILD_TESTING
        CMAKE_EXPORT_NO_PACKAGE_REGISTRY
        CMAKE_POLICY_DEFAULT_CMP0025

    CMake Generate step failed.  Build files cannot be regenerated correctly.
    error: builder for '/nix/store/2l0dl8hb022nk8a8asdrvhnc3fnivz1w-libcxx-headers-15.0.6.drv' failed with exit code 1;
           last 10 log lines:
           > -- Generating done
           > CMake Warning:
           >   Manually-specified variables were not used by the project:
           >
           >     BUILD_TESTING
           >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
           >     CMAKE_POLICY_DEFAULT_CMP0025
           >
           >
           > CMake Generate step failed.  Build files cannot be regenerated correctly.
           For full logs, run 'nix log /nix/store/2l0dl8hb022nk8a8asdrvhnc3fnivz1w-libcxx-headers-15.0.6.drv'.
    error: 1 dependencies of derivation '/nix/store/2q1nq0kb3cc1qfrjqjnxbwghr9gqq9qm-libcxxabi-15.0.6.drv' failed to build
    error: 1 dependencies of derivation '/nix/store/y2hw71gdlir4skv2rjkn3wk6vk4nr4ik-libcxx-15.0.6.drv' failed to build
