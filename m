From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sioyek build fails with mupdf 1.20.x
Date: Mon, 22 Aug 2022 05:02:09 +0000
Message-ID: <187823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187823
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `sioyek` on current nixpkgs-unstable or master (e.g. `nix build nixpkgs#sioyek`)

### Build log
[Gist link from `nix log /nix/store/w1rjcjfx1knhf5vc94vbmg6pc221wpaz-sioyek-1.4.0.drv`](https://gist.github.com/chuahou/e54a9a8919ceed67a627f51003bf4c70), unfortunately I couldn't find a way to strip the colour codes.

The important errors appear to be
```
pdf_viewer/document.cpp: In member function 'void Document::convert_toc_tree(fz_outline*, std::vector<TocNode*>&)':
pdf_viewer/document.cpp:545:32: error: no match for 'operator==' (operand types are 'fz_location' and 'int')
  545 |                 if (root->page == -1) {
      |                     ~~~~~~~~~~ ^~ ~~
      |                           |       |
      |                           |       int
      |                           fz_location
```
```
pdf_viewer/pdf_renderer.cpp:318:125: error: cannot convert 'fz_quad*' to 'int*'
  318 |                                 int num_results = fz_search_page(mupdf_context, page, utf8_encode(req.search_term).c_str(), hitboxes, max_hits_per_page);
      |                                                                                                                             ^~~~~~~~
      |                                                                                                                             |
      |                                                                                                                             fz_quad*
```
```
pdf_viewer/document.cpp:552:52: error: cannot convert 'fz_location' to 'int' in assignment
  552 |                         current_node->page = root->page;
      |                                              ~~~~~~^~~~
      |                                                    |
      |                                                    fz_location
```
### Additional context
This was broken by `mupdf` being updated to version 1.20.3 (#184363), which also broke `zathura` (#187305, fixed in #187813). `sioyek` upstream has `mupdf` as a submodule that's set at 1.19.x but nixpkgs's derivation uses its `mupdf` package in `buildInputs` instead.

Upstream is unlikely to upgrade to `mupdf` (https://github.com/ahrm/sioyek/pull/294).

Both using the unaccepted PR to upstream to make `sioyek` compatible with 1.20.x (https://github.com/ahrm/sioyek/pull/294) and using 1.19.0 `mupdf` work, but I'm not sure what would be the best solution moving forward.

Should we
- have `sioyek` build using its `mupdf` submodule somehow, or
- apply a patch to make it compatible with mupdf 1.20.x, or
- keep a separate version of `mupdf` 1.19.0 around in nixpkgs to provide to this derivation, or
- override `mupdf` in this derivation (such as using the following)?
  ```nix
  let mupdf' = mupdf.overrideAttrs (old: rec {
    inherit (old) pname;
    version = "1.19.0";
    src = fetchurl {
      url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
      sha256 = "1vfyhlqq1a0k0drcggly4bgsjasmf6lmpfbdi5xcrwdbzkagrbr1";
    };
  }); in
  ```
### Notify maintainers
Notifying @podocarp as mentioned in `meta.maintainers`.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220820.13711c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bxiy4hzvzsml5knnj0labdw6y2qgvmvj-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187823
