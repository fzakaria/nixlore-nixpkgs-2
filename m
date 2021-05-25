From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] nginx: Fix off-by-one in DNS resolver heap write
Date: Tue, 25 May 2021 22:17:16 +0000
Message-ID: <124433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124433
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes CVE-2021-23027

https://www.openwall.com/lists/oss-security/2021/05/25/5

I originally tried applying https://nginx.org/download/patch.2021.resolver.txt, but that patch for some reason didn't find the src file.
```sh
❯ nix-build -A nginx
these derivations will be built:
  /nix/store/vf7sgcpb59jkk60l8aykkmsb1z9aijii-nginx-1.18.0.drv
building '/nix/store/vf7sgcpb59jkk60l8aykkmsb1z9aijii-nginx-1.18.0.drv' on 'ssh://hexa@phoibe.cysec.de'...
unpacking sources
unpacking source archive /nix/store/hxa3gqx34w019jgdjp756pdfwnlq5nry-nginx-1.18.0.tar.gz
source root is nginx-1.18.0
setting SOURCE_DATE_EPOCH to timestamp 1587478146 of file nginx-1.18.0/CHANGES
patching sources
# prePatch ls works!
src/core/ngx_resolver.c
applying patch /nix/store/sc131zdz663kid2crlba7axarykyjirx-nix-etag-1.15.4.patch
patching file src/http/ngx_http_core_module.c
Hunk #1 succeeded at 1657 (offset 74 lines).
Hunk #2 succeeded at 1674 (offset 74 lines).
applying patch /nix/store/zwz37yd9whxjj8inym5vg21b5plp1k0x-nix-skip-check-logs-path.patch
patching file auto/install
applying patch /nix/store/6ib35bgpv3c943csgwhhckzfl3pnr4za-CVE-2021-23017.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/core/ngx_resolver.c
|+++ src/core/ngx_resolver.c
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored

```
Related: #124400

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124433
base-commit: 1d7bb8d42555983a1ba441e689e4fe479d21b748
