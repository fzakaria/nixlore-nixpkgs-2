From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Mon, 31 Jul 2023 21:33:57 +0000
Message-ID: <246209.rc1279899569@nixpkgs.nixlore.dev>
In-Reply-To: <246209.rc1279897553@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev> <246209.rc1279897553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#discussion_r1279899569
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/numcpp/default.nix b/pkgs/development/libraries/numcpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  postInstall = ''
> +    substituteInPlace $out/share/NumCpp/cmake/NumCppConfig.cmake \
> +      --replace "\''${PACKAGE_PREFIX_DIR}/" ""
> +  '';
> +
> +  NIX_CFLAGS_COMPILE="-Wno-error";
> +

It might be necessary to disable for this if `stdenv.isDarwin` - I can't get the tests to build on macos 10.15:
```
/tmp/nix-build-numcpp-2.11.0.drv-0/source/test/pytest/src/Functions.cpp:2678:16: error: call to 'signbit' is ambiguous
        return signbit(inValue);
               ^~~~~~~
/tmp/nix-build-numcpp-2.11.0.drv-0/source/test/pytest/src/Functions.cpp:3733:49: note: in instantiation of function template specialization 'FunctionsInterface::signbitScalar<double>' requested here
    m.def("signbitScalar", &FunctionsInterface::signbitScalar<double>);
                                                ^
/nix/store/nq85mb7p7fwcm1cad3af02i3kdmsybii-libcxx-11.1.0-dev/include/c++/v1/math.h:329:1: note: candidate function [with _A1 = double]
signbit(_A1 __lcpp_x) _NOEXCEPT
^
/tmp/nix-build-numcpp-2.11.0.drv-0/source/include/NumCpp/Functions/signbit.hpp:46:10: note: candidate function [with dtype = double]
    bool signbit(dtype inValue) noexcept
```
:shrug:
