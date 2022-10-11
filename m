From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_teleport:_9.1.2_=E2=86=92_10.3.1,_enable_libfid?= =?utf-8?q?o2_support?=
Date: Tue, 11 Oct 2022 00:14:19 +0000
Message-ID: <194271.c1273932766@nixpkgs.nixlore.dev>
In-Reply-To: <194271@nixpkgs.nixlore.dev>
References: <194271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194271#issuecomment-1273932766
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk it looks like this might broke the package on OS X:

```
[...]
github.com/gravitational/teleport/lib/teleterm/apiserver/handler
github.com/gravitational/teleport/lib/teleterm/apiserver
github.com/gravitational/teleport/lib/teleterm
k8s.io/kubectl/pkg/polymorphichelpers
github.com/gravitational/teleport/tool/tsh
# github.com/gravitational/teleport/tool/tsh
/nix/store/g7y2wkkcx4v03fw4djrcyxmr22dphr4x-go-1.18.6/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
ld: file not found: /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
error: builder for '/nix/store/1jgr63987kbmyp5j9cxdfikgdvzvbj0h-teleport-10.3.1.drv' failed with exit code 1
error: program '/nix/store/jvx0rdfarpk75j74afwy9qvc3kv877xr-nix-2.11.0/bin/nix-shell' failed with exit code 100
```
