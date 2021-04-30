From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 05:33:28 +0000
Message-ID: <111487.rc623622024@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc622562869@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc622562869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622024
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -248,8 +248,8 @@ buildStdenv.mkDerivation ({
>        $(< ${buildStdenv.cc}/nix-support/libc-cflags) \
>        $(< ${buildStdenv.cc}/nix-support/cc-cflags) \
>        $(< ${buildStdenv.cc}/nix-support/libcxx-cxxflags) \
> -      ${lib.optionalString buildStdenv.cc.isClang "-idirafter ${buildStdenv.cc.cc}/lib/clang/${lib.getVersion buildStdenv.cc.cc}/include"} \
> -      ${lib.optionalString buildStdenv.cc.isGNU "-isystem ${buildStdenv.cc.cc}/include/c++/${lib.getVersion buildStdenv.cc.cc} -isystem ${buildStdenv.cc.cc}/include/c++/${lib.getVersion buildStdenv.cc.cc}/${buildStdenv.hostPlatform.config}"} \
> +      ${lib.optionalString buildStdenv.cc.isClang "-idirafter ${buildStdenv.cc.cc.lib}/lib/clang/${lib.getVersion buildStdenv.cc.cc}/include"} \

since `cc` is defined as `libllvm.out`, the output is "predetermined" and stuff like `lib.getLib` won't work. it's a bummer but the only solution I can think of is to do "out" and "bin" instead of "out" and "lib" (i.e change the default output).
