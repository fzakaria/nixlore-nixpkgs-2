From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Mon, 09 Nov 2020 16:03:57 +0000
Message-ID: <102195.c724107305@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-724107305
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have modified your suggestion to more of what I want, but the flag still is not changed. However, I did notice this error in the build log:
```
: CommandLine Error: Option 'polly-delicm-max-ops' registered more than once!
LLVM ERROR: inconsistency in registered CommandLine options
```
```
final: prev:

{
  llvm = prev.llvm.overrideAttrs (oldAttrs: {
    cmakeFlags = with prev.stdenv; [         <--- Blindly changed stdenv to prev.stdenv, because Nix complained about undefined variable.
      "-DCMAKE_BUILD_TYPE=${if debugVersion then "Debug" else "Release"}"
      "-DLLVM_INSTALL_UTILS=ON" # Needed by rustc 
      "-DLLVM_BUILD_TESTS=OFF"        <--- This is what I want
      "-DLLVM_ENABLE_FFI=ON"
      "-DLLVM_ENABLE_RTTI=ON" 
      "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}" 
      "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}" 
      "-DLLVM_ENABLE_DUMP=ON"
    ] ++ optionals enableSharedLibraries [
      "-DLLVM_LINK_LLVM_DYLIB=ON"
    ] ++ optionals enableManpages [
      "-DLLVM_BUILD_DOCS=ON"
      "-DLLVM_ENABLE_SPHINX=ON"
      "-DSPHINX_OUTPUT_MAN=ON" 
      "-DSPHINX_OUTPUT_HTML=OFF"
      "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
    ] ++ optionals (!isDarwin) [
      "-DLLVM_BINUTILS_INCDIR=${libbfd.dev}/include" 
    ] ++ optionals isDarwin [
      "-DLLVM_ENABLE_LIBCXX=ON"
      "-DCAN_TARGET_i386=false"
    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
      "-DCMAKE_CROSSCOMPILING=True" 
      "-DLLVM_TABLEGEN=${buildPackages.llvm_10}/bin/llvm-tblgen"
    ];
  });
}
```
