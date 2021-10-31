From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `c3d` will fail the build with gcc-11: ITK-4.13/vcl_compiler.h:123:4: error: #error "Dunno about this gcc"
Date: Sun, 31 Oct 2021 09:40:05 +0000
Message-ID: <143963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143963
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`itk` probably will need explicit `gcc-11` support
```
$ nix-build -E 'with import <nixpkgs> {}; c3d.override { stdenv = gcc11Stdenv; }'
...
[ 13%] Building CXX object CMakeFiles/cnd_adapters.dir/adapters/ApplyNoise.cxx.o
In file included from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/vcl_limits.h:5,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkNumericTraits.h:51,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkConceptChecking.h:32,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkAtomicIntDetail.h:39,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkAtomicInt.h:38,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkTimeStamp.h:33,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkLightObject.h:23,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkObject.h:31,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkCreateObjectFunction.h:21,
                 from /nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/itkObjectFactoryBase.h:31,
                 from /build/source/itkextras/PovRayIO/itkPovRayDF3ImageIOFactory.h:20,
                 from /build/source/itkextras/PovRayIO/itkPovRayDF3ImageIOFactory.cxx:17:
/nix/store/ybg1sx19rghhz1fn84r7cmp6cjxa130z-itk-4.13.3/include/ITK-4.13/vcl_compiler.h:123:4: error: #error "Dunno about this gcc"
  123 | #  error "Dunno about this gcc"
      |    ^~~~~
```
### Notify maintainers

c3d: @bcdarwin
itk: @viric

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: c3d
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143963
