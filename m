From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeBinaryWrapper fixes for Darwin
Date: Fri, 10 Dec 2021 21:36:28 +0000
Message-ID: <150079.c991311830@nixpkgs.nixlore.dev>
In-Reply-To: <150079@nixpkgs.nixlore.dev>
References: <150079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-991311830
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem I just detected:

When setting `sandbox = true` on macOS Big Sur (x86), an trying to run the tests, I'm getting:
```
$ nix-build -A makeBinaryWrapper.passthru.tests
these derivations will be built:
  /nix/store/ypa249hapa52hclxgzn2hm587cbmqcbc-make-binary-wrapper.sh.drv
  /nix/store/7gr9icmimx2rq5kprzzg7vnp8jxv43wc-hook.drv
  /nix/store/amhyywm2pb9kd82hpflfm352qsprim5d-envcheck.drv
  /nix/store/0f7laklp2k624a58y4dy15b4gzp8ak4r-test-wrapper_suffix.drv
  /nix/store/2557sm5fipgcvs6w6ldlrwf5jdz05506-test-wrapper_env.drv
  /nix/store/fmy4z0rw8j6sl1ivxnix2cyf7njjikc4-test-wrapper_inherit-argv0.drv
  /nix/store/jdyvcgkr6agjys9sw7cjq8byglpyln53-test-wrapper_invalid-env.drv
  /nix/store/ky3a5d7j078g8g4aas7c60jkhcxdc798-test-wrapper_add-flags.drv
  /nix/store/mv4d4vrm36gb1grmvrnfjs2c50l2i8fb-test-wrapper_argv0.drv
  /nix/store/qhz3i0dwgdjaj7lyn243s0nly02xd76s-test-wrapper_basic.drv
  /nix/store/r95rh6safj8ph5bh7mmnqdf09ivfy3c2-test-wrapper_chdir.drv
  /nix/store/xy7wphhy2gp6f80llqkl9xxlwj957aa7-test-wrapper_combination.drv
  /nix/store/zjlg7i2fi1kz6g9ch3dhbyyypndivr2g-test-wrapper_prefix.drv
  /nix/store/5q526ykiwqsngw0qgydhyx8kl7jhd335-make-binary-wrapper-test.drv
error: while setting up the build environment: getting attributes of path '/usr/lib/libSystem.B.dylib': No such file or directory
```
Seems like something is expecting libSystem.B.dylib to exist in the file system - but [all system shared libraries were removed from the file system in the macOS Big Sur upgrade](https://developer.apple.com/documentation/macos-release-notes/macos-big-sur-11_0_1-release-notes#Kernel).

To check whether a system library exists in macOS Big Sur it is possible to use:
```c
// From #include <mach-io/dyld>
static bool _dyld_shared_cache_contains_path(const char *path)
```
