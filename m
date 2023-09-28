From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 05:36:06 +0000
Message-ID: <256884.c1738495902@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1738495902
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few more things to fix on darwin unfortunately.
If we don't care about the end-to-end tests, the quick fix is:
```
  src = fetchFromGitHub {
    owner = "just-buildsystem";
    repo = "justbuild";
    rev = "v${version}";
    sha256 = "sha256-36njngcGmRtYh/U3wkZUAU6ivPQ8qP8zVj1JzI9TuDY=";

    postFetch = ''
      rm -rf $out/test/end-to-end/targets
    '';
  };
```
This brings out some other issues - CONF needs to be set for a specific platform, or it gets confused on mac if not provided explicitly:
```
export JUST_BUILD_CONF=`echo $PATH | jq -R '{ ENV: { PATH: . }, "ADD_CFLAGS": ["-Wno-error=pedantic"], "ADD_CXXFLAGS": ["-Wno-error=pedantic"], "ARCH": "'$(uname -m)'" }'`
```
Then we get a number of clang crashes:
```
tack dump:
0.      Program arguments: /nix/store/adq7mqvlblq6ck2a3qcimlx7lgaj71p6-clang-11.1.0/bin/clang++ @/private/tmp/nix-build-justbuild-1.2.1.drv-0/cc-params.BpZogy 
1.      <eof> parser at end of file
2.      /private/tmp/nix-build-justbuild-1.2.1.drv-0/build/src/src/buildtool/build_engine/base_maps/entity_name.hpp:249:27: instantiating function definition 'BuildMaps::Base::ParseEntityName<nlohmann::json_abi_v3_11_2::basic_json<std::map, std::vector, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, bool, long long, unsigned long long, double, std::allocator, adl_serializer, std::__1::vector<unsigned char, std::__1::allocator<unsigned char>>>>'
3.      /private/tmp/nix-build-justbuild-1.2.1.drv-0/build/src/src/buildtool/build_engine/base_maps/entity_name.hpp:211:27: instantiating function definition 'BuildMaps::Base::ParseEntityName_3<nlohmann::json_abi_v3_11_2::basic_json<std::map, std::vector, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, bool, long long, unsigned long long, double, std::allocator, adl_serializer, std::__1::vector<unsigned char, std::__1::allocator<unsigned char>>>>'
0  libLLVM.dylib            0x000000010e631c38 llvm::sys::PrintStackTrace(llvm::raw_ostream&) + 68
1  libLLVM.dylib            0x000000010e630b58 llvm::sys::RunSignalHandlers() + 128
2  libLLVM.dylib            0x000000010e631198 llvm::sys::CleanupOnSignal(unsigned long) + 276
3  libLLVM.dylib            0x000000010e5733a8 CrashRecoverySignalHandler(int) + 216
4  libsystem_platform.dylib 0x0000000185e26a24 _sigtramp + 56
5  libclang-cpp.11.1.dylib  0x000000010746d5e0 clang::Expr::isDefaultArgument() const + 60
6  libclang-cpp.11.1.dylib  0x000000010746d5e0 clang::Expr::isDefaultArgument() const + 60
7  libclang-cpp.11.1.dylib  0x0000000107da9308 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformExprs(clang::Expr* const*, unsigned int, bool, llvm::SmallVectorImpl<clang::Expr*>&, bool*) + 180
...
```
and namespace problems:
```
/private/tmp/nix-build-justbuild-1.2.1.drv-0/build/src/src/buildtool/file_system/file_system_manager.hpp:1159:27: error: use of undeclared identifier 'read'
            while ((len = read(in.fd, buf.data(), buf.size())) > 0) {
```
This may be fixed on newer clang/llvm, but haven't tried.
Using `gccStdenv` instead of `stdenv` brings up different kind of namespace/include issues:
```
/private/tmp/nix-build-justbuild-1.2.1.drv-0/build/src/src/buildtool/file_system/file_system_manager.hpp:1159:31: error: ‘read’ was not declared in this scope; did you mean ‘fread’?
 1159 |             while ((len = read(in.fd, buf.data(), buf.size())) > 0) {
      |                           ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
May be easier to mark broken on `stdenv.isDarwin` with reference to this comment if you don't have hardware to debug and fix this. (unless someone wants to dig in deeper)
