From: "shinzui" <shinzui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages_4_07.ocaml: build fails on aarch64-apple-darwin
Date: Sun, 26 Dec 2021 01:29:25 +0000
Message-ID: <152167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152167
X-GitHub-Login: shinzui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building OCaml 4.07.1 fails on aarch64-apple-darwin.

The build goes pretty far before failing with the following error:

Logs
```
make[4]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1/ocamldoc/stdlib_non_prefixed'
mkdir -p stdlib_man
../boot/ocamlrun -I ../otherlibs/unix -I ../otherlibs/str ./ocamldoc -man -d stdlib_man -nostdlib -I stdlib_non_prefixed \
-t "OCaml library" -man-mini ../ocamldoc/stdlib_non_prefixed/pervasives.mli ../ocamldoc/stdlib_non_prefixed/spacetime.mli ../ocamldoc/stdlib_non_prefixed/arg.mli ../ocamldoc/stdlib_non_prefixed/array.mli ../ocamldoc/stdlib_non_prefixed/arrayLabels.mli ../ocamldoc/stdlib_non_prefixed/bigarray.mli ../ocamldoc/stdlib_non_prefixed/buffer.mli ../ocamldoc/stdlib_non_prefixed/bytes.mli ../ocamldoc/stdlib_non_prefixed/bytesLabels.mli ../ocamldoc/stdlib_non_prefixed/callback.mli ../ocamldoc/stdlib_non_prefixed/camlinternalFormat.mli ../ocamldoc/stdlib_non_prefixed/camlinternalFormatBasics.mli ../ocamldoc/stdlib_non_prefixed/camlinternalLazy.mli ../ocamldoc/stdlib_non_prefixed/camlinternalMod.mli ../ocamldoc/stdlib_non_prefixed/camlinternalOO.mli ../ocamldoc/stdlib_non_prefixed/char.mli ../ocamldoc/stdlib_non_prefixed/complex.mli ../ocamldoc/stdlib_non_prefixed/digest.mli ../ocamldoc/stdlib_non_prefixed/ephemeron.mli ../ocamldoc/stdlib_non_prefixed/filename.mli ../ocamldoc/stdlib_non_prefixed/float.mli ../ocamldoc/stdlib_non_prefixed/format.mli ../ocamldoc/stdlib_non_prefixed/gc.mli ../ocamldoc/stdlib_non_prefixed/genlex.mli ../ocamldoc/stdlib_non_prefixed/hashtbl.mli ../ocamldoc/stdlib_non_prefixed/int32.mli ../ocamldoc/stdlib_non_prefixed/int64.mli ../ocamldoc/stdlib_non_prefixed/lazy.mli ../ocamldoc/stdlib_non_prefixed/lexing.mli ../ocamldoc/stdlib_non_prefixed/list.mli ../ocamldoc/stdlib_non_prefixed/listLabels.mli ../ocamldoc/stdlib_non_prefixed/map.mli ../ocamldoc/stdlib_non_prefixed/marshal.mli ../ocamldoc/stdlib_non_prefixed/moreLabels.mli ../ocamldoc/stdlib_non_prefixed/nativeint.mli ../ocamldoc/stdlib_non_prefixed/obj.mli ../ocamldoc/stdlib_non_prefixed/oo.mli ../ocamldoc/stdlib_non_prefixed/parsing.mli ../ocamldoc/stdlib_non_prefixed/printexc.mli ../ocamldoc/stdlib_non_prefixed/printf.mli ../ocamldoc/stdlib_non_prefixed/queue.mli ../ocamldoc/stdlib_non_prefixed/random.mli ../ocamldoc/stdlib_non_prefixed/scanf.mli ../ocamldoc/stdlib_non_prefixed/seq.mli ../ocamldoc/stdlib_non_prefixed/set.mli ../ocamldoc/stdlib_non_prefixed/sort.mli ../ocamldoc/stdlib_non_prefixed/stack.mli ../ocamldoc/stdlib_non_prefixed/stdLabels.mli ../ocamldoc/stdlib_non_prefixed/stream.mli ../ocamldoc/stdlib_non_prefixed/string.mli ../ocamldoc/stdlib_non_prefixed/stringLabels.mli ../ocamldoc/stdlib_non_prefixed/sys.mli ../ocamldoc/stdlib_non_prefixed/uchar.mli ../ocamldoc/stdlib_non_prefixed/weak.mli ../ocamldoc/stdlib_non_prefixed/ast_helper.mli ../ocamldoc/stdlib_non_prefixed/ast_invariants.mli ../ocamldoc/stdlib_non_prefixed/ast_iterator.mli ../ocamldoc/stdlib_non_prefixed/ast_mapper.mli ../ocamldoc/stdlib_non_prefixed/asttypes.mli ../ocamldoc/stdlib_non_prefixed/attr_helper.mli ../ocamldoc/stdlib_non_prefixed/builtin_attributes.mli ../ocamldoc/stdlib_non_prefixed/depend.mli ../ocamldoc/stdlib_non_prefixed/docstrings.mli ../ocamldoc/stdlib_non_prefixed/lexer.mli ../ocamldoc/stdlib_non_prefixed/location.mli ../ocamldoc/stdlib_non_prefixed/longident.mli ../ocamldoc/stdlib_non_prefixed/parse.mli ../ocamldoc/stdlib_non_prefixed/parser.mli ../ocamldoc/stdlib_non_prefixed/parsetree.mli ../ocamldoc/stdlib_non_prefixed/pprintast.mli ../ocamldoc/stdlib_non_prefixed/printast.mli ../ocamldoc/stdlib_non_prefixed/syntaxerr.mli ../ocamldoc/stdlib_non_prefixed/arg_helper.mli ../ocamldoc/stdlib_non_prefixed/build_path_prefix_map.mli ../ocamldoc/stdlib_non_prefixed/ccomp.mli ../ocamldoc/stdlib_non_prefixed/clflags.mli ../ocamldoc/stdlib_non_prefixed/config.mli ../ocamldoc/stdlib_non_prefixed/consistbl.mli ../ocamldoc/stdlib_non_prefixed/identifiable.mli ../ocamldoc/stdlib_non_prefixed/misc.mli ../ocamldoc/stdlib_non_prefixed/numbers.mli ../ocamldoc/stdlib_non_prefixed/profile.mli ../ocamldoc/stdlib_non_prefixed/strongly_connected_components.mli ../ocamldoc/stdlib_non_prefixed/targetint.mli ../ocamldoc/stdlib_non_prefixed/tbl.mli ../ocamldoc/stdlib_non_prefixed/terminfo.mli ../ocamldoc/stdlib_non_prefixed/warnings.mli ../ocamldoc/stdlib_non_prefixed/str.mli ../ocamldoc/stdlib_non_prefixed/unix.mli ../ocamldoc/stdlib_non_prefixed/unixLabels.mli ../ocamldoc/stdlib_non_prefixed/graphics.mli ../ocamldoc/stdlib_non_prefixed/graphicsX11.mli ../ocamldoc/stdlib_non_prefixed/dynlink.mli ../ocamldoc/stdlib_non_prefixed/thread.mli ../ocamldoc/stdlib_non_prefixed/mutex.mli ../ocamldoc/stdlib_non_prefixed/condition.mli ../ocamldoc/stdlib_non_prefixed/event.mli ../ocamldoc/stdlib_non_prefixed/threadUnix.mli ../ocamldoc/stdlib_non_prefixed/pparse.mli ../ocamldoc/stdlib_non_prefixed/typemod.mli ../ocamldoc/stdlib_non_prefixed/simplif.mli \
-initially-opened-module Pervasives
Fatal error: cannot find file './ocamldoc'
make[3]: *** [Makefile:393: stdlib_man/Pervasives.3o] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1/ocamldoc'
make[2]: *** [Makefile:1057: ocamldoc] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1'
make[1]: *** [Makefile:512: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1'
make: *** [Makefile:519: bootstrap] Error 2
error: builder for '/nix/store/y72qpf6sa00r9y9pvrdl29c15xxwlxd8-ocaml-4.07.1.drv' failed with exit code 2;
       last 10 log lines:
       > -t "OCaml library" -man-mini ../ocamldoc/stdlib_non_prefixed/pervasives.mli ../ocamldoc/stdlib_non_prefixed/spacetime.mli ../ocamldoc/stdlib_non_prefixed/arg.mli ../ocamldoc/stdlib_non_prefixed/array.mli ../ocamldoc/stdlib_non_prefixed/arrayLabels.mli ../ocamldoc/stdlib_non_prefixed/bigarray.mli ../ocamldoc/stdlib_non_prefixed/buffer.mli ../ocamldoc/stdlib_non_prefixed/bytes.mli ../ocamldoc/stdlib_non_prefixed/bytesLabels.mli ../ocamldoc/stdlib_non_prefixed/callback.mli ../ocamldoc/stdlib_non_prefixed/camlinternalFormat.mli ../ocamldoc/stdlib_non_prefixed/camlinternalFormatBasics.mli ../ocamldoc/stdlib_non_prefixed/camlinternalLazy.mli ../ocamldoc/stdlib_non_prefixed/camlinternalMod.mli ../ocamldoc/stdlib_non_prefixed/camlinternalOO.mli ../ocamldoc/stdlib_non_prefixed/char.mli ../ocamldoc/stdlib_non_prefixed/complex.mli ../ocamldoc/stdlib_non_prefixed/digest.mli ../ocamldoc/stdlib_non_prefixed/ephemeron.mli ../ocamldoc/stdlib_non_prefixed/filename.mli ../ocamldoc/stdlib_non_prefixed/float.mli ../ocamldoc/stdlib_non_prefixed/format.mli ../ocamldoc/stdlib_non_prefixed/gc.mli ../ocamldoc/stdlib_non_prefixed/genlex.mli ../ocamldoc/stdlib_non_prefixed/hashtbl.mli ../ocamldoc/stdlib_non_prefixed/int32.mli ../ocamldoc/stdlib_non_prefixed/int64.mli ../ocamldoc/stdlib_non_prefixed/lazy.mli ../ocamldoc/stdlib_non_prefixed/lexing.mli ../ocamldoc/stdlib_non_prefixed/list.mli ../ocamldoc/stdlib_non_prefixed/listLabels.mli ../ocamldoc/stdlib_non_prefixed/map.mli ../ocamldoc/stdlib_non_prefixed/marshal.mli ../ocamldoc/stdlib_non_prefixed/moreLabels.mli ../ocamldoc/stdlib_non_prefixed/nativeint.mli ../ocamldoc/stdlib_non_prefixed/obj.mli ../ocamldoc/stdlib_non_prefixed/oo.mli ../ocamldoc/stdlib_non_prefixed/parsing.mli ../ocamldoc/stdlib_non_prefixed/printexc.mli ../ocamldoc/stdlib_non_prefixed/printf.mli ../ocamldoc/stdlib_non_prefixed/queue.mli ../ocamldoc/stdlib_non_prefixed/random.mli ../ocamldoc/stdlib_non_prefixed/scanf.mli ../ocamldoc/stdlib_non_prefixed/seq.mli ../ocamldoc/stdlib_non_prefixed/set.mli ../ocamldoc/stdlib_non_prefixed/sort.mli ../ocamldoc/stdlib_non_prefixed/stack.mli ../ocamldoc/stdlib_non_prefixed/stdLabels.mli ../ocamldoc/stdlib_non_prefixed/stream.mli ../ocamldoc/stdlib_non_prefixed/string.mli ../ocamldoc/stdlib_non_prefixed/stringLabels.mli ../ocamldoc/stdlib_non_prefixed/sys.mli ../ocamldoc/stdlib_non_prefixed/uchar.mli ../ocamldoc/stdlib_non_prefixed/weak.mli ../ocamldoc/stdlib_non_prefixed/ast_helper.mli ../ocamldoc/stdlib_non_prefixed/ast_invariants.mli ../ocamldoc/stdlib_non_prefixed/ast_iterator.mli ../ocamldoc/stdlib_non_prefixed/ast_mapper.mli ../ocamldoc/stdlib_non_prefixed/asttypes.mli ../ocamldoc/stdlib_non_prefixed/attr_helper.mli ../ocamldoc/stdlib_non_prefixed/builtin_attributes.mli ../ocamldoc/stdlib_non_prefixed/depend.mli ../ocamldoc/stdlib_non_prefixed/docstrings.mli ../ocamldoc/stdlib_non_prefixed/lexer.mli ../ocamldoc/stdlib_non_prefixed/location.mli ../ocamldoc/stdlib_non_prefixed/longident.mli ../ocamldoc/stdlib_non_prefixed/parse.mli ../ocamldoc/stdlib_non_prefixed/parser.mli ../ocamldoc/stdlib_non_prefixed/parsetree.mli ../ocamldoc/stdlib_non_prefixed/pprintast.mli ../ocamldoc/stdlib_non_prefixed/printast.mli ../ocamldoc/stdlib_non_prefixed/syntaxerr.mli ../ocamldoc/stdlib_non_prefixed/arg_helper.mli ../ocamldoc/stdlib_non_prefixed/build_path_prefix_map.mli ../ocamldoc/stdlib_non_prefixed/ccomp.mli ../ocamldoc/stdlib_non_prefixed/clflags.mli ../ocamldoc/stdlib_non_prefixed/config.mli ../ocamldoc/stdlib_non_prefixed/consistbl.mli ../ocamldoc/stdlib_non_prefixed/identifiable.mli ../ocamldoc/stdlib_non_prefixed/misc.mli ../ocamldoc/stdlib_non_prefixed/numbers.mli ../ocamldoc/stdlib_non_prefixed/profile.mli ../ocamldoc/stdlib_non_prefixed/strongly_connected_components.mli ../ocamldoc/stdlib_non_prefixed/targetint.mli ../ocamldoc/stdlib_non_prefixed/tbl.mli ../ocamldoc/stdlib_non_prefixed/terminfo.mli ../ocamldoc/stdlib_non_prefixed/warnings.mli ../ocamldoc/stdlib_non_prefixed/str.mli ../ocamldoc/stdlib_non_prefixed/unix.mli ../ocamldoc/stdlib_non_prefixed/unixLabels.mli ../ocamldoc/stdlib_non_prefixed/graphics.mli ../ocamldoc/stdlib_non_prefixed/graphicsX11.mli ../ocamldoc/stdlib_non_prefixed/dynlink.mli ../ocamldoc/stdlib_non_prefixed/thread.mli ../ocamldoc/stdlib_non_prefixed/mutex.mli ../ocamldoc/stdlib_non_prefixed/condition.mli ../ocamldoc/stdlib_non_prefixed/event.mli ../ocamldoc/stdlib_non_prefixed/threadUnix.mli ../ocamldoc/stdlib_non_prefixed/pparse.mli ../ocamldoc/stdlib_non_prefixed/typemod.mli ../ocamldoc/stdlib_non_prefixed/simplif.mli \
       > -initially-opened-module Pervasives
       > Fatal error: cannot find file './ocamldoc'
       > make[3]: *** [Makefile:393: stdlib_man/Pervasives.3o] Error 2
       > make[3]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1/ocamldoc'
       > make[2]: *** [Makefile:1057: ocamldoc] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1'
       > make[1]: *** [Makefile:512: all] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.1.drv-0/ocaml-4.07.1'
       > make: *** [Makefile:519: bootstrap] Error 2
       For full logs, run 'nix log /nix/store/y72qpf6sa00r9y9pvrdl29c15xxwlxd8-ocaml-4.07.1.drv'.

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A ocaml-ng.ocamlPackages_4_07.ocaml '<nixpkgs>'`

### Additional context
```
nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixpkgs-21.11pre325602.51acb65b302"`
 - nixpkgs: `/Users/shinzui/.config/dotfiles.nix/nixpkgs.nix`
 ```
### Notify maintainers

@bobrik

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

- system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixpkgs-21.11pre325602.51acb65b302"`
 - nixpkgs: `/Users/shinzui/.config/dotfiles.nix/nixpkgs.nix`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152167
