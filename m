From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation Fault in webkitgtk-2.36.5 build for 22.05
Date: Mon, 08 Aug 2022 18:48:31 +0000
Message-ID: <185695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185695
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please help me with my problem building`/nix/store/l1s62c01m8wcbrag4h66wgmrk7mdjpdc-webkitgtk-2.36.5.drv`?

It fails with
```
FAILED: Source/WebCore/CMakeFiles/WebCore.dir/__/__/WebCore/DerivedSources/unified-sources/UnifiedSource-3a52ce78-118.cpp.o 

<removed to shorten>

In file included from /build/webkitgtk-2.36.5/Source/WebCore/config.h:56,
                 from /build/webkitgtk-2.36.5/build/WebCore/DerivedSources/JSSVGFEFloodElement.cpp:21,
                 from /build/webkitgtk-2.36.5/build/WebCore/DerivedSources/unified-sources/UnifiedSource-3a52ce78-118.cpp:1:
/build/webkitgtk-2.36.5/build/WTF/Headers/wtf/FastMalloc.h:314:53: internal compiler error: Segmentation fault
  314 |     void* operator new(size_t, void* p) { return p; } \
      |                                                     ^
/build/webkitgtk-2.36.5/build/WTF/Headers/wtf/FastMalloc.h:347:5: note: in expansion of macro 'WTF_MAKE_FAST_ALLOCATED_IMPL'
  347 |     WTF_MAKE_FAST_ALLOCATED_IMPL \
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/webkitgtk-2.36.5/build/JavaScriptCore/PrivateHeaders/JavaScriptCore/YarrJIT.h:68:5: note: in expansion of macro 'WTF_MAKE_FAST_ALLOCATED'
   68 |     WTF_MAKE_FAST_ALLOCATED(BoyerMooreFastCandidates);
      |     ^~~~~~~~~~~~~~~~~~~~~~~
0x1778217 internal_error(char const*, ...)
        ???:0
0x8fbfb6 ggc_set_mark(void const*)
        ???:0
0x865690 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864f87 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864f41 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x8651a3 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x8657ad gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864d4f gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864f4f gt_ggc_mx_lang_tree_node(void*)
        ???:0
0xaf6190 gt_ggc_mx_vec_tree_va_gc_(void*)
        ???:0
0xaa0eac ggc_mark_roots()
        ???:0
0x8fc8a1 ggc_collect()
        ???:0
0x979374 cgraph_node::finalize_function(tree_node*, bool)
        ???:0
0x84e96a expand_or_defer_fn(tree_node*)
        ???:0
0x80402e c_parse_file()
        ???:0
0x8d5a7d c_common_parse_file()
        ???:0

<removed to shorten>

ninja: build stopped: subcommand failed.
error: builder for '/nix/store/l1s62c01m8wcbrag4h66wgmrk7mdjpdc-webkitgtk-2.36.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/q3wx7iykw88rcqfyji08i3m9lqixwfg0-evolution-data-server-3.44.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yc3hwai8yypb6l0x7zxbbwcrldjzsra7-gnome-shell-42.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v5lm8qhkw5zl6kqg204fpcafnsiar9h5-tracker-miners-3.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vz3g5k42v1bfhvbmgscpgl1j4mkg8ym0-gnome-terminal-3.44.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gmm36g6ihci38sfj9ldy1qrli3rj27d6-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3fpczah7bbbk290iin07afs7dl2h83js-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g6nq1nxhm5j5slbid823qgzpaiqrphs8-nixos-system-cyan-22.05.git.ce49cb7792a.drv' failed to build
````

### Steps To Reproduce
I ran `nixos-rebuild switch` on my system.

Here is `/nix/store/l1s62c01m8wcbrag4h66wgmrk7mdjpdc-webkitgtk-2.36.5.drv`, the problematic derivation. https://gist.github.com/lapp0/6ddd1955ef195ffa5a407f74746f4c5d

### Build log
https://gist.github.com/lapp0/a20cf200b8815c5745888979ef17b531

### Notify maintainers

@bobby285271
@hedning
@dasj19
@maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.114, NixOS, 22.05 (Quokka), 22.05.git.5fb3a179605`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220505_f4102de`
 - channels(andrew): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185695
