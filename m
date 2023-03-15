From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Wed, 15 Mar 2023 13:37:26 +0000
Message-ID: <219778.c1470026453@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1470026453
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, quickly checked a diff in `fetchAttr` between `{linux,darwin}-x86_64` (`/nix/store/b7f4k0i0pl95fxdlxh2q6a4plr6rn4k3-bazel-build-jaxlib-0.3.22-deps.tar.gz` and `/nix/store/9yl3a0nn2wk9ps8l0wps314msy0z8vja-bazel-build-jaxlib-0.3.22-deps.tar.gz`)
There's some diff
```diff
diff -r a/external/nsync/WORKSPACE b/external/nsync/WORKSPACE
1,2d0
< # DO NOT EDIT: automatically generated WORKSPACE file for _tf_http_archive rule
< workspace(name = "nsync")
...
Only in b/external/nsync: bazel
Only in b/external/nsync: BUILD
Only in a/external/nsync: BUILD.bazel
Only in b/external/nsync: builds
Only in b/external/nsync: CMakeLists.txt
Only in b/external/nsync: CONTRIBUTING
Only in b/external/nsync: .gitignore
Only in b/external/nsync: internal
Only in b/external/nsync: LICENSE
Only in b/external/nsync: platform
Only in b/external/nsync: public
Only in b/external/nsync: README
Only in b/external/nsync: testing
Only in b/external/nsync: tools
```
there are also bunch of broken links in archives, not sure if they get unbroken during real build
```console
$ ls -la a/external/nsync
... BUILD.bazel -> NIX_BUILD_TOP/output/external/org_tensorflow/third_party/systemlibs/nsync.BUILD
... WORKSPACE
```
