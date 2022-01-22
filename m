From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RenderDoc-1.16 package fails to build
Date: Sat, 22 Jan 2022 01:55:53 +0000
Message-ID: <156119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156119
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm not able to get RenderDoc package working (any more).

Enabling the package appears to build something and fails:
> /build/source/qrenderdoc/Code/pyrenderdoc/function_conversion.h:328:3: error: could not convert '<lambda closure object>ConvertFunc<std::function<bool(const Bindpoint&)> >::<lambda()>{global_internal_handle, funcname, PyObjectRefCounter(funcptr), ExceptionHandler(exHandle)}' from 'ConvertFunc<std::function<bool(const Bindpoint&)> >::<lambda()>' to 'std::function<bool(const Bindpoint&)>'
/build/source/qrenderdoc/Code/pyrenderdoc/function_conversion.h: In instantiation of 'funcType ConvertFunc(const char*, PyObject*, ExceptionHandler) [with funcType = std::function<bool(const VKPipe::DescriptorBinding&)>; PyObject = _object]':

Final spew:
```
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/y8lrdh7xn1l511azb994afwvphc5jbgs-renderdoc-1.16.drv' failed with exit code 2;
       last 10 log lines:
       > compiling .obj/moc_ToolWindowManagerWrapper.cpp
       > compiling .obj/moc_ScintillaDocument.cpp
       > compiling .obj/moc_ScintillaEdit.cpp
       > compiling .obj/moc_ScintillaEditBase.cpp
       > compiling .obj/moc_ScintillaQt.cpp
       > At global scope:
       > cc1plus: note: unrecognized command-line option '-Wno-unknown-warning' may have been intended to silence earlier diagnostics
       > linking ../bin/qrenderdoc
       > [100%] Built target build-qrenderdoc
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/y8lrdh7xn1l511azb994afwvphc5jbgs-renderdoc-1.16.drv'.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p renderdoc`

### Expected behavior
Package works, I'm able to run QRenderDoc.

### Screenshots

### Additional context
Last time I updated ~ month ago, and it was working.

### Notify maintainers
cc @janson

### Metadata
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.5.1, channels(root): "nixos-22.05pre346355.d5dae6569ea", channels(kvark): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156119
