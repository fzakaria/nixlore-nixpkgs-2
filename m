From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ocaml-ng.ocamlPackages_5_0.mdx
Date: Wed, 19 Apr 2023 08:46:36 +0000
Message-ID: <227024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227024
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```sh-session
$ nix-build -A ocaml-ng.ocamlPackages_5_0.mdx
```
### Build log

Important parts:
```sh-session
...
398 | (rule
399 |  (target prelude.actual)
400 |  (deps (package mdx) (source_tree prelude))
401 |  (action
402 |   (with-stdout-to %{target}
403 |    (chdir prelude
404 |     (run ocaml-mdx test --output - --prelude-str "#require \"lwt\"" --prelude-str "toto:let x = \"42\"" test-case.md)))))
(cd _build/default/test/bin/mdx-test/expect/prelude && ../../../../../../install/default/bin/ocaml-mdx test --output - --prelude-str '#require "lwt"' --prelude-str 'toto:let x = "42"' test-case.md) > _build/defaul>
Got an error while evaluating:
---
#require "lwt"
---
No such package: bigarray - required by `lwt.unix'
Done: 92% (822/886, 64 left) (jobs: 16)^M                                       ^MDone: 93% (842/897, 55 left, 1 failed) (jobs: 16)^M                                                 ^MDone: 93% (842/897, 55 left, >
(cd _build/default && /nix/store/q951w69v8kbdrw6shdpibnl594yfr0by-diffutils-3.9/bin/diff -u test/bin/mdx-test/expect/lwt/test-case.md test/bin/mdx-test/expect/lwt.actual)
--- test/bin/mdx-test/expect/lwt/test-case.md   2023-04-19 08:32:48.313302890 +0000
+++ test/bin/mdx-test/expect/lwt.actual 2023-04-19 08:32:48.654289502 +0000
@@ -2,6 +2,7 @@
 
 \```ocaml
 # #require "lwt";;
+No such package: bigarray - required by `lwt.unix'
 # let x = Lwt.return 3;;
 val x : int Lwt.t = <abstr>
 \```
@@ -10,7 +11,9 @@
 
 \```ocaml
 # Lwt.return 4;;
-- : int = 4
+Line 1, characters 1-13:
+Error: Unbound module Lwt_main
 # Lwt_list.map_p Lwt.return [1;2;3];;
-- : int list = [1; 2; 3]
+Line 1, characters 1-34:
+Error: Unbound module Lwt_main
 \```
Done: 96% (889/919, 30 left, 1 failed) (jobs: 16)^M                                                 ^MDone: 97% (915/937, 22 left, 2 failed) (jobs: 10)^M                                                 ^MDone: 98%>
Testing `Mdx'.
This run has ID `07TRW5AD'.

  [OK]          Block           0   Header.infer_from_file: "".
...
  [OK]          Util            2   String.english_conjonction: three.
...skipping...
 # Lwt_list.map_p Lwt.return [1;2;3];;
-- : int list = [1; 2; 3]
+Line 1, characters 1-34:
+Error: Unbound module Lwt_main
 \```
Done: 96% (889/919, 30 left, 1 failed) (jobs: 16)^M                                                 ^MDone: 97% (915/937, 22 left, 2 failed) (jobs: 10)^M                                                 ^MDone: 98%>
Testing `Mdx'.
This run has ID `07TRW5AD'.

  [OK]          Block           0   Header.infer_from_file: "".
```

### Additional context

Is there a missing `propogatedBuildInput` or something like this? I’m not quite sure. `nix-build -A ocaml-ng.ocamlPackages_4_14.mdx` succeeds. It stops some downstream packages from building. Along with, is there a use for like `dos2unix` to remove these `^M`s?

### Notify maintainers

@romildo 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 (command hung after *shrug*)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227024
