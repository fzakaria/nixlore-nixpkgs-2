From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Fri, 14 Oct 2022 07:30:56 +0000
Message-ID: <191724.c1278602576@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1278602576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there's a problem.  During stdenv bootstrapping on `*-darwin` it breaks completely, probably because there's a different version of bash.  We'll need to fix that.

Tail log with extra prints triggered:
```
++ echo 'BASH_VERSION=4.4.23(1)-release'
BASH_VERSION=4.4.23(1)-release
++ set -x
++ '[' -d /nix/store/v93qhmqncd2cxg9llw23py4l58h9drl8-bootstrap-stage0-CF/include ']'
++ '[' -d /nix/store/v93qhmqncd2cxg9llw23py4l58h9drl8-bootstrap-stage0-CF/Library/Frameworks ']'
++ echo ' -F/nix/store/rsl77yd5mm22gvlrdqhqdva8n4axb1p8-bootstrap-tools/Library/Frameworks -frandom-seed=6la2>
++ grep -q -F /nix/store/v93qhmqncd2cxg9llw23py4l58h9drl8-bootstrap-stage0-CF/Library/Frameworks
+ exitHandler
+ exitCode=1
+ set +e
+ '[' -n '' ']'
+ ((  1 != 0  ))
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
+ declare -F '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ declare -F failureHook
++ type -p failureHook
++ '[' -n '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ return 1
```
