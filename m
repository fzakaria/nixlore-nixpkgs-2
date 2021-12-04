From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 09:26:33 +0000
Message-ID: <148535.c985997883@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-985997883
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcc build failure:

hm, this is really weird. I've entered a build shell with `nix-shell -A bcc`, ran unpackPhase cmakeConfigurePhase and... there's just no include path for libbpf?

```
$ env | grep bpf
nativeBuildInputs=/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6 /nix/store/ja2c6vmg2xz40v6xxz0pjjvls3f1wx59-hook /nix/store/vv743igvmpgr25p0vihyf4pms08hi6sr-hook /nix/store/zmb027dm68kgpx5pg1xgfbq11qxybm13-python-remove-tests-dir-hook /nix/store/fivxgjz8rplffmzijnw8sgqn9ynidrkl-python3.9-setuptools-57.2.0 /nix/store/hr5q7snw3rjmvgw88q2grisn32cmmr0z-python-catch-conflicts-hook /nix/store/ky0kj7cgh8k4rmf5bq4cw16ldc754vjr-python-remove-bin-bytecode-hook /nix/store/k2na6g7ykmc3ck8vmyj3vhx4pcw4i3n9-python-imports-check-hook.sh /nix/store/sdhnq0ngx5kfz55q2lrfdc5jjrpri3bq-python-namespaces-hook.sh /nix/store/6rnp1psxb8lhyrgfaif9hvs94anvs3hg-hook /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2 /nix/store/p6kqbla658ksalqwapplsas7qfrk16xb-flex-2.6.4 /nix/store/6kc28ix1fng215s3dx88fi94nbjfp976-bison-3.8.2 /nix/store/d1sqpma11wgqjymffik7hyx7l56f666r-llvm-7.1.0-dev /nix/store/bm2ddhnxq8kpwlapvsd7v6vdwcgi5bnn-libbpf-0.5.0
```

`NIX_CFLAGS_COMPILE` doesn't include the libbpf installdir/include, similarly for libs, and there's no PKG_CONFIG_PATH or equivalent either.

I don't see how this could have ever worked, I think I'm missing something and nix-shell isn't the way to test builds anymore - what am I missing?


EDIT: well, I was missing `-DCMAKE_USE_LIBBPF_PACKAGE=ON` for starters, helps to look at your commit that went back to submodule.... And that I was too tired to make the difference between build inputs and native build inputs... sigh. Back on track.
