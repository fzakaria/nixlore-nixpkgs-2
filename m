From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-qt: init at 20200403
Date: Sun, 17 Nov 2024 17:27:14 +0000
Message-ID: <253368.rc1845544606@nixpkgs.nixlore.dev>
In-Reply-To: <253368.patch.93c1d0e0d950@nixpkgs.nixlore.dev>
References: <253368@nixpkgs.nixlore.dev> <253368.patch.93c1d0e0d950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253368#discussion_r1845544606
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanovna-qt/package.nix b/pkgs/by-name/na/nanovna-qt/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$out/lib")
> +  '';
> +
> +  meta = with lib; {

Please set meta.platforms = linux or fix
```
       > libtool: compile:  clang++ -DPACKAGE_NAME=\"vna\" -DPACKAGE_TARNAME=\"vna\" -DPACKAGE_VERSION=\"version-0.1\" "-DPACKAGE_STRING=\"vna version-0.1\"" -DPACKAGE_BUGREPORT=\"54525305+nanovna@users.noreply.github.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"vna\" -DVERSION=\"version-0.1\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I. -I../include -O2 --std=c++0x -fPIC -fwrapv -fno-delete-null-pointer-checks -funsigned-char -fno-strict-aliasing -Wno-pmf-conversions -DEIGEN_DONT_VECTORIZE -DEIGEN_DISABLE_UNALIGNED_ARRAY_ASSERT -g -O2 -c platform_abstraction.C  -fno-common -DPIC -o .libs/platform_abstraction.o
       > warning: unknown warning option '-Wno-pmf-conversions'; did you mean '-Wno-int-conversions'? [-Wunknown-warning-option]
       > platform_abstraction.C:83:20: error: use of undeclared identifier 'POLLRDHUP'
       >                 if(pfd.revents & POLLRDHUP) break;
       >                                  ^
       > 1 warning and 1 error generated.
       > make[1]: *** [Makefile:454: platform_abstraction.lo] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-nanovna-qt-20200403.drv-0/source/libxavna'
       > make: *** [Makefile:384: all-recursive] Error 1
```
