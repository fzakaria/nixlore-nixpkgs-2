From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tests.cc-wrapper: run on more compilers
Date: Thu, 07 Sep 2023 23:00:18 +0000
Message-ID: <253752.c1710866639@nixpkgs.nixlore.dev>
In-Reply-To: <253752@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752#issuecomment-1710866639
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin fails with
```
ld: warning: object file (floatuntitf_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: ld: warning: object file (trunctfsf2_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: ld: warning: could not create compact unwind for ___fixunstfdi: register 20 saved somewhere other than in frame
object file (fixtfti_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: object file (extendhftf2_s.o) was built for newer macOS version (11.0) than being linked (10.5)
could not create compact unwind for ___fixtfdi: register 20 saved somewhere other than in frame
ld: warning: object file (trunctfhf2_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: could not create compact unwind for ___trunctfhf2: register 20 saved somewhere other than in frame
ld: warning: object file (fixhfti_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: could not create compact unwind for ___fixhfti: register 20 saved somewhere other than in frame
ld: warning: object file (extenddftf2_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: could not create compact unwind for ___fixtfti: register 20 saved somewhere other than in frame
ld: warning: ld: warning: object file (fixunshfti_s.o) was built for newer macOS version (11.0) than being linked (10.5)object file (floatuntihf_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: object file (trunctfdf2_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: could not create compact unwind for ___trunctfdf2: register 20 saved somewhere other than in frame
ld: warning: could not create compact unwind for ___floatuntihf: register 20 saved somewhere other than in frame
ld: warning: could not create compact unwind for ___trunctfsf2: register 20 saved somewhere other than in frame
ld: warning: object file (floattihf_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: could not create compact unwind for ___floattihf: register 20 saved somewhere other than in frame
ld: warning: 
ld: warning: could not create compact unwind for ___fixunshfti: register 20 saved somewhere other than in frame
object file (enable-execute-stack_s.o) was built for newer macOS version (11.0) than being linked (10.5)ld: warning: dylib (/nix/store/yvkqnf5nq9g204k3f61cvw5v9c09ngbg-gettext-0.21.1/lib/libintl.dylib) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: object file (emutls_s.o) was built for newer macOS version (11.0) than being linked (10.5)
ld: warning: could not create compact unwind for ___emutls_get_address: registers 23 and 24 not saved contiguously in frame
ld: warning: could not create compact unwind for ___enable_execute_stack: registers 19 and 20 not saved contiguously in frame
ld: symbol dyld_stub_binding_helper not found, normally in crt1.o/dylib1.o/bundle1.o for architecture arm64
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:995: libgcc_s.dylib] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gcc-11.4.0.drv-0/build/aarch64-apple-darwin/libgcc'
make[2]: *** [Makefile:18100: all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gcc-11.4.0.drv-0/build'
make[1]: *** [Makefile:22716: stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcc-11.4.0.drv-0/build'
make: *** [Makefile:23037: bootstrap] Error 2
```

EDIT: workaround added
