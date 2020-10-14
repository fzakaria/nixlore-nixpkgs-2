From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Wed, 14 Oct 2020 14:56:55 +0000
Message-ID: <99984.c708458834@nixpkgs.nixlore.dev>
In-Reply-To: <99984@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#issuecomment-708458834
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin also needs `Python3`, but finds a Python2 substitute in some framework.

~~Trying to figure out why the initial test for build dir equality goes
wrong, so that `HandleOutOfTreeLLVM.cmake` gets called.~~
It should be called. The monorepo layout is orthogonal to standalone build.

On 10/14/20, Holger Wünsche <notifications@github.com> wrote:
> I just tried rebuilding the current master version of libcxx, but it is
> actually broken, because of the missing monorepo-layout :(
> Is this the same problem as on darwin (before the changes here)?
>
> Regarding `LIBCXX_STANDALONE_BUILD`, this is set by cmake (in
> libcxx/cmake/Modules/HandleOutOfTreeLLVM.cmake). So I don't think it should
> be set.
> Reading the CMakeLists.txt file, it seems python is mandatory when building
> standalone (and cmake >3.12). I don't understand, why darwin doesn't need
> it, since the cmake code is (shortened):
> ```
> if (LIBCXX_STANDALONE_BUILD)
>   if(CMAKE_VERSION VERSION_LESS 3.12)
>     [...]
>   else()
>     find_package(Python3 COMPONENTS Interpreter)
>     if(NOT Python3_Interpreter_FOUND)
>       find_package(Python2 COMPONENTS Interpreter REQUIRED)
>       [...]
>     endif()
>   endif()
> endif()
> ```
> Are you building libc++ in a sandbox? Maybe cmake finds a python version.
>
> error:
> ```
> libc++abi now requires being built in a monorepo layout with libcxx
> available
> ```
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/99984#issuecomment-708424424
