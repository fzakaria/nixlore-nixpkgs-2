From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs builds different on my system, compared to inside a docker container
Date: Sun, 23 Apr 2023 13:39:08 +0000
Message-ID: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to run nodejs on my nixos system, it attempts to build nodejs from source, rather than use the binary cache

### Steps to reproduce

Run this command on my system, you can see it attempts to build nodejs from source, this is bad:
```
$ nix-shell -p nodejs --dry-run
these derivations will be built:
  /nix/store/gxr007lvkx23j75pdp94pr44ivgrwyy3-nodejs-18.15.0.drv
these paths will be fetched (38.69 MiB download, 39.19 MiB unpacked):
  /nix/store/3fah1gvzz9a1la4dr1qp4r8jvk22iz82-pkg-config-0.29.2
  /nix/store/7g1ahlh4arijw4gzggbcjdz00gjpp4b2-node-v18.15.0.tar.xz
  /nix/store/9fqaqjjjvgk8fcy05319dhpgg7zwhvfx-http-parser-2.9.4
  /nix/store/liawqp5fjqna6gnrpp8rs3x1gfb5fxjj-pkg-config-wrapper-0.29.2
```
Here is the derivation that's being used for nodejs, `nix show-derivation /nix/store/gxr007lvkx23j75pdp94pr44ivgrwyy3-nodejs-18.15.0.drv`:
```
{
  "/nix/store/gxr007lvkx23j75pdp94pr44ivgrwyy3-nodejs-18.15.0.drv": {
    "outputs": {
      "libv8": {
        "path": "/nix/store/9ip3sqyc3f0m1306rqsny84hlgxsbcf9-nodejs-18.15.0-libv8"
      },
      "out": {
        "path": "/nix/store/q8pgawgndzhjfxns3mrcb7aahkr8kxc6-nodejs-18.15.0"
      }
    },
    "inputSrcs": [
      "/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh",
      "/nix/store/ay9ps6p97mf12nybf9d4r3nyina81b87-setup-hook.sh",
      "/nix/store/cg9pf70w99aa7nbwm08kwchplb6rqshc-revert-arm64-pointer-auth.patch",
      "/nix/store/cqn0y2wklslppakf9zwrwm6c139mh9dj-disable-darwin-v8-system-instrumentation.patch",
      "/nix/store/z3xpyq84lw3ij13g0g3khcy136da1g7g-bypass-darwin-xcrun-node16.patch"
    ],
    "inputDrvs": {
      "/nix/store/06z6fgi6pxznzasvyqg8za3rv2bqkgcp-python3-3.10.10.drv": [
        "out"
      ],
      "/nix/store/5l92g2q5ymaii3pz7s36y88madg6rs54-pkg-config-wrapper-0.29.2.drv": [
        "out"
      ],
      "/nix/store/97qra9ndw8pyfi55m2d6898gqr5nk3fq-which-2.21.drv": [
        "out"
      ],
      "/nix/store/fvhxsrg9vbabmyh7xirgcrmfmg31pma2-libuv-1.44.2.drv": [
        "out"
      ],
      "/nix/store/mbw46idlsjk79gx4w91kv7q1sqjx9rzh-openssl-3.0.8.drv": [
        "dev",
        "out"
      ],
      "/nix/store/p38k93galz1wjbz7icw6plg8gznlbgbm-http-parser-2.9.4.drv": [
        "out"
      ],
      "/nix/store/pc8gk9qcc2jmfsjlrvjx2h0yvlciq82g-icu4c-72.1.drv": [
        "dev"
      ],
      "/nix/store/q0ml0xhn7vlranc9h2gh7kwy357jmr4h-bash-5.2-p15.drv": [
        "out"
      ],
      "/nix/store/w184rg11rf6ridzdxhq6w9jm70706wf0-stdenv-linux.drv": [
        "out"
      ],
      "/nix/store/wfb8f6nsrnfhpw7ya1dwj3k9d4vx6li1-gcc-wrapper-12.2.0.drv": [
        "out"
      ],
      "/nix/store/whrmqngan2zssd4cw9pfzrw686v13cc9-zlib-1.2.13.drv": [
        "dev",
        "out"
      ],
      "/nix/store/wvkdnjafainbrlmn3kxh3zgvcpypda0k-node-v18.15.0.tar.xz.drv": [
        "out"
      ],
      "/nix/store/xhrw8ihf1s7x971xmhc84i3p2xmxc4hq-coreutils-9.1.drv": [
        "out"
      ]
    },
    "platform": "x86_64-linux",
    "builder": "/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash",
    "args": [
      "-e",
      "/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh"
    ],
    "env": {
      "CC_host": "cc",
      "CXX_host": "c++",
      "__contentAddressed": "",
      "__structuredAttrs": "",
      "buildInputs": "/nix/store/lf6arf2qj94qs6bkzfl2y75chb7awmx9-zlib-1.2.13-dev /nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2 /nix/store/8m54v44ggv77z9hc7y0jiyii6r99hw5a-openssl-3.0.8-dev /nix/store/9fqaqjjjvgk8fcy05319dhpgg7zwhvfx-http-parser-2.9.4 /nix/store/4kzp60197xfqmnz6iqnwx5zk7w24qwk9-icu4c-72.1-dev",
      "builder": "/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "--shared-libuv --shared-libuv-libpath=/nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2/lib --shared-openssl --shared-openssl-libpath=/nix/store/ijk9j536zs30kha06rr966gplwxd7fbg-openssl-3.0.8/lib --shared-zlib --shared-zlib-libpath=/nix/store/2ldgh1qis9p4zf8bgsdm7897gw8vv36g-zlib-1.2.13/lib --with-intl=system-icu --without-dtrace",
      "configurePlatforms": "",
      "depsBuildBuild": "/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0 /nix/store/8m54v44ggv77z9hc7y0jiyii6r99hw5a-openssl-3.0.8-dev /nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2 /nix/store/lf6arf2qj94qs6bkzfl2y75chb7awmx9-zlib-1.2.13-dev",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "dontDisableStatic": "1",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "libv8": "/nix/store/9ip3sqyc3f0m1306rqsny84hlgxsbcf9-nodejs-18.15.0-libv8",
      "mesonFlags": "",
      "moveToDev": "",
      "name": "nodejs-18.15.0",
      "nativeBuildInputs": "/nix/store/41z9sjq6821qbfiqcqz9y67mkjr9d7cs-which-2.21 /nix/store/liawqp5fjqna6gnrpp8rs3x1gfb5fxjj-pkg-config-wrapper-0.29.2 /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10",
      "out": "/nix/store/q8pgawgndzhjfxns3mrcb7aahkr8kxc6-nodejs-18.15.0",
      "outputs": "out libv8",
      "patches": "/nix/store/cqn0y2wklslppakf9zwrwm6c139mh9dj-disable-darwin-v8-system-instrumentation.patch /nix/store/z3xpyq84lw3ij13g0g3khcy136da1g7g-bypass-darwin-xcrun-node16.patch /nix/store/cg9pf70w99aa7nbwm08kwchplb6rqshc-revert-arm64-pointer-auth.patch",
      "pname": "nodejs",
      "postInstall": "PATH=$out/bin:$PATH patchShebangs $out\n\nmkdir -p $out/share/bash-completion/completions/\nHOME=$TMPDIR $out/bin/npm completion > $out/share/bash-completion/completions/npm\nfor dir in \"$out/lib/node_modules/npm/man/\"*; do\n  mkdir -p $out/share/man/$(basename \"$dir\")\n  for page in \"$dir\"/*; do\n    ln -rs $page $out/share/man/$(basename \"$dir\")\n  done\ndone\n\n\n# install the missing headers for node-gyp\ncp -r /nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2/include/* /nix/store/8m54v44ggv77z9hc7y0jiyii6r99hw5a-openssl-3.0.8-dev/include/* /nix/store/lf6arf2qj94qs6bkzfl2y75chb7awmx9-zlib-1.2.13-dev/include/* $out/include/node\n\n# assemble a static v8 library and put it in the 'libv8' output\nmkdir -p $libv8/lib\npushd out/Release/obj.target\nfind . -path \"./torque_*/**/*.o\" -or -path \"./v8*/**/*.o\" | sort -u >files\nar -cqs $libv8/lib/libv8.a @files\n\npopd\n\n# copy v8 headers\ncp -r deps/v8/include $libv8/\n\n# create a pkgconfig file for v8\nmajor=$(grep V8_MAJOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)\nminor=$(grep V8_MINOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)\npatch=$(grep V8_PATCH_LEVEL deps/v8/include/v8-version.h | cut -d ' ' -f 3)\nmkdir -p $libv8/lib/pkgconfig\ncat > $libv8/lib/pkgconfig/v8.pc << EOF\nName: v8\nDescription: V8 JavaScript Engine\nVersion: $major.$minor.$patch\nLibs: -L$libv8/lib -lv8 -pthread -licui18n\nCflags: -I$libv8/include\nEOF\n",
      "postPatch": "patchShebangs .\n\n# fix tests\nfor a in test/parallel/test-child-process-env.js \\\n         test/parallel/test-child-process-exec-env.js \\\n         test/parallel/test-child-process-default-options.js \\\n         test/fixtures/syntax/good_syntax_shebang.js \\\n         test/fixtures/syntax/bad_syntax_shebang.js ; do\n  substituteInPlace $a \\\n    --replace \"/usr/bin/env\" \"/nix/store/arbxkmcgv9h8pjgj95c6d7r86yb77rl5-coreutils-9.1/bin/env\"\ndone\n",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "setOutputFlags": "",
      "setupHook": "/nix/store/ay9ps6p97mf12nybf9d4r3nyina81b87-setup-hook.sh",
      "src": "/nix/store/7g1ahlh4arijw4gzggbcjdz00gjpp4b2-node-v18.15.0.tar.xz",
      "stdenv": "/nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "version": "18.15.0"
    }
  }
}
```
Compare this to running the same command in a `nixos/nix` docker container, on the last line you can see it fetches `nodejs` from the binary cache:
```
bash-5.1# nix-shell -p nodejs
these 64 paths will be fetched (135.05 MiB download, 587.74 MiB unpacked):
...
copying path '/nix/store/njh6p007ymbmcgas5l7sqqxfmm394zx1-nodejs-18.15.0' from 'https://cache.nixos.org'...
```
Here is the derivation that's being used inside the docker container, `nix --extra-experimental-features nix-command show-derivation /nix/store/njh6p007ymbmcgas5l7sqqxfmm394zx1-nodejs-18.15.0`
```
{
  "/nix/store/4gqcynvdkf6r2vknhs56sdjl6fqpcrwi-nodejs-18.15.0.drv": {
    "outputs": {
      "libv8": {
        "path": "/nix/store/60mrflih58pm47h687cqbxvb6igc9nc3-nodejs-18.15.0-libv8"
      },
      "out": {
        "path": "/nix/store/njh6p007ymbmcgas5l7sqqxfmm394zx1-nodejs-18.15.0"
      }
    },
    "inputSrcs": [
      "/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh",
      "/nix/store/ay9ps6p97mf12nybf9d4r3nyina81b87-setup-hook.sh",
      "/nix/store/cg9pf70w99aa7nbwm08kwchplb6rqshc-revert-arm64-pointer-auth.patch",
      "/nix/store/cqn0y2wklslppakf9zwrwm6c139mh9dj-disable-darwin-v8-system-instrumentation.patch",
      "/nix/store/z3xpyq84lw3ij13g0g3khcy136da1g7g-bypass-darwin-xcrun-node16.patch"
    ],
    "inputDrvs": {
      "/nix/store/06z6fgi6pxznzasvyqg8za3rv2bqkgcp-python3-3.10.10.drv": [
        "out"
      ],
      "/nix/store/5l92g2q5ymaii3pz7s36y88madg6rs54-pkg-config-wrapper-0.29.2.drv": [
        "out"
      ],
      "/nix/store/97qra9ndw8pyfi55m2d6898gqr5nk3fq-which-2.21.drv": [
        "out"
      ],
      "/nix/store/fvhxsrg9vbabmyh7xirgcrmfmg31pma2-libuv-1.44.2.drv": [
        "out"
      ],
      "/nix/store/mbw46idlsjk79gx4w91kv7q1sqjx9rzh-openssl-3.0.8.drv": [
        "dev",
        "out"
      ],
      "/nix/store/p38k93galz1wjbz7icw6plg8gznlbgbm-http-parser-2.9.4.drv": [
        "out"
      ],
      "/nix/store/pc8gk9qcc2jmfsjlrvjx2h0yvlciq82g-icu4c-72.1.drv": [
        "dev"
      ],
      "/nix/store/q0ml0xhn7vlranc9h2gh7kwy357jmr4h-bash-5.2-p15.drv": [
        "out"
      ],
      "/nix/store/w184rg11rf6ridzdxhq6w9jm70706wf0-stdenv-linux.drv": [
        "out"
      ],
      "/nix/store/wfb8f6nsrnfhpw7ya1dwj3k9d4vx6li1-gcc-wrapper-12.2.0.drv": [
        "out"
      ],
      "/nix/store/whrmqngan2zssd4cw9pfzrw686v13cc9-zlib-1.2.13.drv": [
        "dev",
        "out"
      ],
      "/nix/store/wvkdnjafainbrlmn3kxh3zgvcpypda0k-node-v18.15.0.tar.xz.drv": [
        "out"
      ],
      "/nix/store/xhrw8ihf1s7x971xmhc84i3p2xmxc4hq-coreutils-9.1.drv": [
        "out"
      ]
    },
    "system": "x86_64-linux",
    "builder": "/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash",
    "args": [
      "-e",
      "/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh"
    ],
    "env": {
      "CC_host": "cc",
      "CXX_host": "c++",
      "__structuredAttrs": "",
      "buildInputs": "/nix/store/lf6arf2qj94qs6bkzfl2y75chb7awmx9-zlib-1.2.13-dev /nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2 /nix/store/8m54v44ggv77z9hc7y0jiyii6r99hw5a-openssl-3.0.8-dev /nix/store/9fqaqjjjvgk8fcy05319dhpgg7zwhvfx-http-parser-2.9.4 /nix/store/4kzp60197xfqmnz6iqnwx5zk7w24qwk9-icu4c-72.1-dev",
      "builder": "/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "--shared-libuv --shared-libuv-libpath=/nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2/lib --shared-openssl --shared-openssl-libpath=/nix/store/ijk9j536zs30kha06rr966gplwxd7fbg-openssl-3.0.8/lib --shared-zlib --shared-zlib-libpath=/nix/store/2ldgh1qis9p4zf8bgsdm7897gw8vv36g-zlib-1.2.13/lib --with-intl=system-icu --without-dtrace",
      "configurePlatforms": "",
      "depsBuildBuild": "/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0 /nix/store/8m54v44ggv77z9hc7y0jiyii6r99hw5a-openssl-3.0.8-dev /nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2 /nix/store/lf6arf2qj94qs6bkzfl2y75chb7awmx9-zlib-1.2.13-dev",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "dontDisableStatic": "1",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "libv8": "/nix/store/60mrflih58pm47h687cqbxvb6igc9nc3-nodejs-18.15.0-libv8",
      "mesonFlags": "",
      "moveToDev": "",
      "name": "nodejs-18.15.0",
      "nativeBuildInputs": "/nix/store/41z9sjq6821qbfiqcqz9y67mkjr9d7cs-which-2.21 /nix/store/liawqp5fjqna6gnrpp8rs3x1gfb5fxjj-pkg-config-wrapper-0.29.2 /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10",
      "out": "/nix/store/njh6p007ymbmcgas5l7sqqxfmm394zx1-nodejs-18.15.0",
      "outputs": "out libv8",
      "patches": "/nix/store/cqn0y2wklslppakf9zwrwm6c139mh9dj-disable-darwin-v8-system-instrumentation.patch /nix/store/z3xpyq84lw3ij13g0g3khcy136da1g7g-bypass-darwin-xcrun-node16.patch /nix/store/cg9pf70w99aa7nbwm08kwchplb6rqshc-revert-arm64-pointer-auth.patch",
      "pname": "nodejs",
      "postInstall": "PATH=$out/bin:$PATH patchShebangs $out\n\nmkdir -p $out/share/bash-completion/completions/\nHOME=$TMPDIR $out/bin/npm completion > $out/share/bash-completion/completions/npm\nfor dir in \"$out/lib/node_modules/npm/man/\"*; do\n  mkdir -p $out/share/man/$(basename \"$dir\")\n  for page in \"$dir\"/*; do\n    ln -rs $page $out/share/man/$(basename \"$dir\")\n  done\ndone\n\n\n# install the missing headers for node-gyp\ncp -r /nix/store/wcdi96dabywjdc03kr844plhk8mcsk5s-libuv-1.44.2/include/* /nix/store/8m54v44ggv77z9hc7y0jiyii6r99hw5a-openssl-3.0.8-dev/include/* /nix/store/lf6arf2qj94qs6bkzfl2y75chb7awmx9-zlib-1.2.13-dev/include/* $out/include/node\n\n# assemble a static v8 library and put it in the 'libv8' output\nmkdir -p $libv8/lib\npushd out/Release/obj.target\nfind . -path \"./torque_*/**/*.o\" -or -path \"./v8*/**/*.o\" | sort -u >files\nar -cqs $libv8/lib/libv8.a @files\n\npopd\n\n# copy v8 headers\ncp -r deps/v8/include $libv8/\n\n# create a pkgconfig file for v8\nmajor=$(grep V8_MAJOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)\nminor=$(grep V8_MINOR_VERSION deps/v8/include/v8-version.h | cut -d ' ' -f 3)\npatch=$(grep V8_PATCH_LEVEL deps/v8/include/v8-version.h | cut -d ' ' -f 3)\nmkdir -p $libv8/lib/pkgconfig\ncat > $libv8/lib/pkgconfig/v8.pc << EOF\nName: v8\nDescription: V8 JavaScript Engine\nVersion: $major.$minor.$patch\nLibs: -L$libv8/lib -lv8 -pthread -licui18n\nCflags: -I$libv8/include\nEOF\n",
      "postPatch": "patchShebangs .\n\n# fix tests\nfor a in test/parallel/test-child-process-env.js \\\n         test/parallel/test-child-process-exec-env.js \\\n         test/parallel/test-child-process-default-options.js \\\n         test/fixtures/syntax/good_syntax_shebang.js \\\n         test/fixtures/syntax/bad_syntax_shebang.js ; do\n  substituteInPlace $a \\\n    --replace \"/usr/bin/env\" \"/nix/store/arbxkmcgv9h8pjgj95c6d7r86yb77rl5-coreutils-9.1/bin/env\"\ndone\n",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "setOutputFlags": "",
      "setupHook": "/nix/store/ay9ps6p97mf12nybf9d4r3nyina81b87-setup-hook.sh",
      "src": "/nix/store/7g1ahlh4arijw4gzggbcjdz00gjpp4b2-node-v18.15.0.tar.xz",
      "stdenv": "/nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "version": "18.15.0"
    }
  }
}
```
From what I can see, the main difference between the two derivations is the version of `nodejs-18.15.0-libv8` that's being used... on my system, I am using a custom one that's been built from source, instead of one from the binary cache?

How do I resolve this?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05pre474575.f00994e78cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(aaron): `"home-manager, nixos-23.05pre476152.2362848adf8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227804
