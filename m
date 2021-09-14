From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian fails to open URLs
Date: Tue, 14 Sep 2021 18:13:57 +0000
Message-ID: <137871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137871
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On Nix unstable / Arch Linux:
When attempting to open a URL in Obsidian markdown knowledge base app (either preview or source view), nothing happens and something like the following is output to console:

```
Opening URL: https://discourse.nixos.org/t/nix-run-does-not-install-unfree-packages-nixpkgs-allow-unfree-doesnt-seem-to-help/12039
grep: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
...(repeated 4x)
xdg-open: file 'https://discourse.nixos.org/t/nix-run-does-not-install-unfree-packages-nixpkgs-allow-unfree-doesnt-seem-to-help/12039' does not exist
```

Same LD error as https://github.com/NixOS/nixpkgs/issues/135068


### Notify maintainers
@bbigras :)

### Edit

adding some information I should have initially included:

```
❯ nix-shell -p nix-info --run "nix-info -m"           
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12-arch1-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(eric): `"nixpkgs-21.11pre312229.08ef0f28e3a"`
 - nixpkgs: `/home/eric/.nix-defexpr/channels/nixpkgs`
 ```

Also the startup log contains further errors:

```
 ❯ obsidian
2021-09-14 19:50:50 Loading main app package /nix/store/8bs347i8cxf0cwqlnzpfznykp3fhjwi7-obsidian-0.12.15/share/obsidian/obsidian.asar
grep: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
basename: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
cut: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
grep: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
which: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
readlink: symbol lookup error: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
MESA-LOADER: failed to open iris: /run/opengl-driver/lib/dri/iris_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load driver: iris
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load swrast driver
MESA-LOADER: failed to open iris: /run/opengl-driver/lib/dri/iris_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load driver: iris
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load driver: kms_swrast
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri)
failed to load swrast driver
2021-09-14 19:50:51 Checking for update using Github
2021-09-14 19:50:51 Success.
2021-09-14 19:50:51 Latest version is 0.12.15
2021-09-14 19:50:51 App is up to date.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137871
