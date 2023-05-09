From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go test broken, cannot find crt1.o and crti.o
Date: Tue, 09 May 2023 23:04:24 +0000
Message-ID: <115205.c1540997541@nixpkgs.nixlore.dev>
In-Reply-To: <115205@nixpkgs.nixlore.dev>
References: <115205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115205#issuecomment-1540997541
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Howdy from the far future. I'm hitting this problem with nixos + bazel + go test. The race detector from go can only run with cgo enabled, and it looks broken to me. I can build with _pure_ (eg: no cgo). Did everyone jump ship or maybe solved the issue in a way that is quick to post and will also solve my particular problem?
>
> shell.nix:
>
> ```nix
> # vim: set expandtab sw=2 ts=2:
> { pkgs ? import <nixpkgs> {} }:
> (pkgs.buildFHSUserEnv {
>   name = "bazel-build";
>   targetPkgs = pkgs: [
>     pkgs.bazel_6
>     pkgs.jdk11
>     pkgs.gcc
>     pkgs.stdenv.cc.cc.lib
>     pkgs.glibc
>     pkgs.zlib
>   ];
> }).env
> ```
>
> BUILD.bazel
>
> ```python
> go_test(                                                                        
>     name = "httpserver_test",                                                   
>     timeout = "short",                                                          
>     srcs = ["server_test.go"],                                                  
>     race = "on",                                                                
>     deps = [                                                                    
>         ":httpserver",                                                          
>         # tons of other references                 
>     ],                                                                          
> )
> ```
>
> The code of the test itself doesn' t matter, it can even be an empty test, but it fails with:
>
> ```
> ➜  events3 git:(nix) ✗nix-shell
> bazel-build-chrootenv:xyko@nixguldukat:~/git/events3$ bazel test //collector/internal/httpserver:httpserver_test
> INFO: Invocation ID: 720f8560-2f77-4ab2-9bc4-67670584f8b0
> INFO: Analyzed target //collector/internal/httpserver:httpserver_test (0 packages loaded, 0 targets configured).
> INFO: Found 1 test target...
> ERROR: /home/xyko/git/events3/collector/internal/httpserver/BUILD.bazel:29:8: GoLink collector/internal/httpserver/httpserver_test_/httpserver_test failed: (Exit 1): builder failed: error executing command (from target //collector/internal/httpserver:httpserver_test) bazel-out/k8-opt-exec-2B5CBBC6/bin/external/go1.19/builder '-param=bazel-out/k8-fastbuild/bin/collector/internal/httpserver/httpserver_test_/httpserver_test-0.params' -- -extld /usr/bin/gcc -race ... (remaining 9 arguments skipped)
> 
> Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
> external/go1.19/pkg/tool/linux_amd64/link: running /usr/bin/gcc failed: exit status 1
> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: cannot find crt1.o: No such file or directory
> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: cannot find crti.o: No such file or directory
> collect2: error: ld returned 1 exit status
> 
> link: error running subcommand external/go1.19/pkg/tool/linux_amd64/link: exit status 2
> Target //collector/internal/httpserver:httpserver_test failed to build
> Use --verbose_failures to see the command lines of failed build steps.
> INFO: Elapsed time: 1.169s, Critical Path: 0.92s
> INFO: 2 processes: 2 internal.
> FAILED: Build did NOT complete successfully
> //collector/internal/httpserver:httpserver_test                 FAILED TO BUILD
> 
> FAILED: Build did NOT complete successfully
> ```
Having the same symptom, except in building not testing, where I require cgo for sqlite. The command thats being invoked in the bazel sandbox is as follows:
```
cd /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/5334/execroot/__main__ && \
  exec env - \
    CC=/usr/bin/gcc \
    CGO_ENABLED=1 \
    GOARCH=amd64 \
    GOOS=linux \
    GOPATH='' \
    GOROOT=external/go_sdk \
    GOROOT_FINAL=GOROOT \
    PATH=/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin:/usr/bin:/bin \
    TMPDIR=/tmp/nix-shell.JRX1kA \
  /home/noah/.cache/bazel/_bazel_noah/install/08b93fd029d79473ab45eac86470e4f4/linux-sandbox -t 15 -w /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/5321/execroot/__main__ -w /tmp/nix-shell.JRX1kA -w /dev/shm -w /tmp -S /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/5321/stats.out -N -D -- bazel-out/k8-opt-exec-C7777A24/bin/external/go_sdk/builder_reset/builder compilepkg -sdk external/go_sdk -installsuffix linux_amd64 -src external/com_github_pjbgf_sha1cd/cgo/fallback_no_cgo.go -src external/com_github_pjbgf_sha1cd/cgo/sha1.go -src external/com_github_pjbgf_sha1cd/cgo/ubc_check.go -src external/com_github_pjbgf_sha1cd/cgo/sha1.c -src external/com_github_pjbgf_sha1cd/cgo/ubc_check.c -src external/com_github_pjbgf_sha1cd/cgo/sha1.h -src external/com_github_pjbgf_sha1cd/cgo/ubc_check.h -embedroot '' -embedroot bazel-out/k8-fastbuild/bin -embedlookupdir external/com_github_pjbgf_sha1cd/cgo -arc 'github.com/pjbgf/sha1cd=github.com/pjbgf/sha1cd=bazel-out/k8-fastbuild/bin/external/com_github_pjbgf_sha1cd/sha1cd.x' -arc 'github.com/pjbgf/sha1cd/ubc=github.com/pjbgf/sha1cd/ubc=bazel-out/k8-fastbuild/bin/external/com_github_pjbgf_sha1cd/ubc/ubc.x' -importpath github.com/pjbgf/sha1cd/cgo -p github.com/pjbgf/sha1cd/cgo -package_list bazel-out/k8-opt-exec-C7777A24/bin/external/go_sdk/packages.txt -o bazel-out/k8-fastbuild/bin/external/com_github_pjbgf_sha1cd/cgo/cgo.a -x bazel-out/k8-fastbuild/bin/external/com_github_pjbgf_sha1cd/cgo/cgo.x -nogo bazel-out/k8-opt-exec-C7777A24-ST-b62283a3abad/bin/sg_nogo_actual_/sg_nogo_actual -gcflags '' -asmflags '' -cppflags '-I external/com_github_pjbgf_sha1cd/cgo -iquote .' -cflags '-U_FORTIFY_SOURCE -fstack-protector -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -fno-canonical-system-headers -Wno-builtin-macro-redefined -D__DATE__="redacted" -D__TIMESTAMP__="redacted" -D__TIME__="redacted" -fPIC' -cxxflags '-U_FORTIFY_SOURCE -fstack-protector -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -std=c++0x -fno-canonical-system-headers -Wno-builtin-macro-redefined -D__DATE__="redacted" -D__TIMESTAMP__="redacted" -D__TIME__="redacted" -fPIC' -objcflags '-U_FORTIFY_SOURCE -fstack-protector -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -fno-canonical-system-headers -Wno-builtin-macro-redefined -D__DATE__="redacted" -D__TIMESTAMP__="redacted" -D__TIME__="redacted" -fPIC' -objcxxflags '-U_FORTIFY_SOURCE -fstack-protector -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -std=c++0x -fno-canonical-system-headers -Wno-builtin-macro-redefined -D__DATE__="redacted" -D__TIMESTAMP__="redacted" -D__TIME__="redacted" -fPIC' -ldflags '-Wl,-no-as-needed -Wl,-z,relro,-z,now -B/usr/bin -B/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin -pass-exit-codes -lstdc++ -lm'
```
and the output being
```
1683670310.919413577: src/main/tools/linux-sandbox.cc:152: calling pipe(2)...
1683670310.919421192: src/main/tools/linux-sandbox.cc:171: calling clone(2)...
1683670310.919891765: src/main/tools/linux-sandbox.cc:180: linux-sandbox-pid1 has PID 1267965
1683670310.919903758: src/main/tools/linux-sandbox-pid1.cc:681: Pid1Main started
1683670310.919937122: src/main/tools/linux-sandbox.cc:197: done manipulating pipes
1683670310.919981796: src/main/tools/linux-sandbox-pid1.cc:285: working dir: /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/2225/execroot/__main__
1683670310.919995703: src/main/tools/linux-sandbox-pid1.cc:320: writable: /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/2225/execroot/__main__
1683670310.920002325: src/main/tools/linux-sandbox-pid1.cc:320: writable: /tmp/nix-shell.ieyeNC
1683670310.920008437: src/main/tools/linux-sandbox-pid1.cc:320: writable: /dev/shm
1683670310.920013346: src/main/tools/linux-sandbox-pid1.cc:320: writable: /tmp
1683670310.920054985: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /
1683670310.920059344: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /dev
1683670310.920062650: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /dev/pts
1683670310.920066026: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /dev/shm
1683670310.920069112: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /dev/mqueue
1683670310.920072218: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /dev/hugepages
1683670310.920074883: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /proc
1683670310.920077668: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /nix
1683670310.920080113: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /nix/store
1683670310.920083149: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/etc
1683670310.920086866: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/etc/rpc
1683670310.920090322: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /nix/store/v4l6aw8km4g2qpc4ysbsbjxcnn7my3fh-glibc-2.37-8/etc
1683670310.920104309: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /nix/store/v4l6aw8km4g2qpc4ysbsbjxcnn7my3fh-glibc-2.37-8/etc/rpc
1683670310.920107936: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /usr
1683670310.920110351: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/login.defs
1683670310.920112925: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/mtab
1683670310.920115390: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/pam.d
1683670310.920117795: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/profile
1683670310.920120259: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/profile.d
1683670310.920122714: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/nix
1683670310.920125119: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/passwd
1683670310.920127533: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/group
1683670310.920129938: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/shadow
1683670310.920132342: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/sudoers
1683670310.920134687: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/machine-id
1683670310.920137131: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/ssl/certs
1683670310.920152821: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /etc/pki
1683670310.920155897: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /boot
1683670310.920158572: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /home
1683670310.920161107: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /mnt
1683670310.920163732: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /opt
1683670310.920166688: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /root
1683670310.920169773: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run
1683670310.920172529: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/keys
1683670310.920175124: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/wrappers
1683670310.920178099: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/credentials/systemd-tmpfiles-setup-dev.service
1683670310.920181836: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/credentials/systemd-sysctl.service
1683670310.920185223: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/credentials/systemd-tmpfiles-setup.service
1683670310.920205321: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/credentials/systemd-resolved.service
1683670310.920208667: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/user/1000
1683670310.920211763: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/docker/netns/ba8d8621851f
1683670310.920214348: src/main/tools/linux-sandbox-pid1.cc:422: remount(nullptr, /run/docker/netns/ba8d8621851f, nullptr, 4129, nullptr) failure (Permission denied) ignored
1683670310.920217734: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/docker/netns/88e0885f560c
1683670310.920219638: src/main/tools/linux-sandbox-pid1.cc:422: remount(nullptr, /run/docker/netns/88e0885f560c, nullptr, 4129, nullptr) failure (Permission denied) ignored
1683670310.920222223: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /run/docker/netns/a9ac3a4de781
1683670310.920223876: src/main/tools/linux-sandbox-pid1.cc:422: remount(nullptr, /run/docker/netns/a9ac3a4de781, nullptr, 4129, nullptr) failure (Permission denied) ignored
1683670310.920226481: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /srv
1683670310.920229256: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys
1683670310.920231982: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/kernel/security
1683670310.920237161: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/fs/cgroup
1683670310.920241059: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/fs/pstore
1683670310.920244335: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/firmware/efi/efivars
1683670310.920249385: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/fs/bpf
1683670310.920252551: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/kernel/debug
1683670310.920255847: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/kernel/config
1683670310.920259203: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /sys/fs/fuse/connections
1683670310.920275274: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /tmp
1683670310.920278039: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /tmp/.X11-unix
1683670310.920280995: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /tmp/.X11-unix/X0
1683670310.920283920: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /var
1683670310.920295452: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /var/lib/docker/overlay2/ec2a01375b7cf964d401580e9929c3728f7d5c5032bd4711e070540de32642fe/merged
1683670310.920299089: src/main/tools/linux-sandbox-pid1.cc:422: remount(nullptr, /var/lib/docker/overlay2/ec2a01375b7cf964d401580e9929c3728f7d5c5032bd4711e070540de32642fe/merged, nullptr, 2101281, nullptr) failure (Permission denied) ignored
1683670310.920311442: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /var/lib/docker/overlay2/70ac47c25501ec73c7951add6a305b8f92a10646ade0f3fbac8bb02fdf26a42f/merged
1683670310.920313917: src/main/tools/linux-sandbox-pid1.cc:422: remount(nullptr, /var/lib/docker/overlay2/70ac47c25501ec73c7951add6a305b8f92a10646ade0f3fbac8bb02fdf26a42f/merged, nullptr, 2101281, nullptr) failure (Permission denied) ignored
1683670310.920322994: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /var/lib/docker/overlay2/00b35b299496165094d34d363d39d128ce643950e34a83368c4235794e8c7b23/merged
1683670310.920325339: src/main/tools/linux-sandbox-pid1.cc:422: remount(nullptr, /var/lib/docker/overlay2/00b35b299496165094d34d363d39d128ce643950e34a83368c4235794e8c7b23/merged, nullptr, 2101281, nullptr) failure (Permission denied) ignored
1683670310.920328625: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/2225/execroot/__main__
1683670310.920332843: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /home/noah/.cache/bazel/_bazel_noah/8fd1d20666a46767e7f29541678514a0/sandbox/linux-sandbox/2225/execroot/__main__
1683670310.920336560: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /tmp/nix-shell.ieyeNC
1683670310.920339436: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /dev/shm
1683670310.920342020: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /tmp
1683670310.920344445: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /tmp/.X11-unix
1683670310.920348282: src/main/tools/linux-sandbox-pid1.cc:400: remount ro: /tmp/.X11-unix/X0
1683670310.920350897: src/main/tools/linux-sandbox-pid1.cc:400: remount rw: /tmp/nix-shell.ieyeNC
1683670310.920444996: src/main/tools/linux-sandbox-pid1.cc:491: calling fork...
1683670310.920518726: src/main/tools/linux-sandbox-pid1.cc:521: child started with PID 2
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
compilepkg: error running subcommand /usr/bin/gcc: exit status 1
1683670314.890964075: src/main/tools/linux-sandbox-pid1.cc:538: wait returned pid=2, status=0x100
1683670314.890970427: src/main/tools/linux-sandbox-pid1.cc:556: child exited normally with code 1
1683670314.891266199: src/main/tools/linux-sandbox.cc:233: child exited normally with code 1
```
`crt{1,i}.o` can both be found in `/usr/lib`, and in fact adding LIBRARY_PATH=/usr/lib to the invocation above results in a successful compilation, but I dont see how I can pass that through bazel. Im not sure why `ld` isnt searching there

Heres the output of `gcc -print-search-dirs`:
```
$ /nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin/gcc -print-search-dirs
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
install: /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/
programs: =/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/:/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-gnu/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../x86_64-unknown-linux-gnu/bin/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../x86_64-unknown-linux-gnu/bin/
libraries: =/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/:/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../x86_64-unknown-linux-gnu/lib/x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../x86_64-unknown-linux-gnu/lib/../lib64/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../x86_64-unknown-linux-gnu/12.2.0/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../lib64/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../x86_64-unknown-linux-gnu/lib/:/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../
```
Of which the second entry in `libraries`, `/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/`, contains `crt{1,i}.o`. Not sure how to proceed here, or if this should be a separate issue
