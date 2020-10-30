From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] xmlsec: fix build in darwin sandbox, make tests (more) reproducible
Date: Fri, 30 Oct 2020 21:31:19 +0000
Message-ID: <102188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
Error: failed to encrypt file "/tmp/testEnc.sh.20201030_201559-52277.tmp.3"
Error: failed to encrypt file with template "/private/tmp/nix-build-xmlsec-1.2.30.drv-0/xmlsec1-1.2.30/tests/nist-aesgcm/aes256/aes256-gcm-96-408-0-128-15.tmpl"
/private/tmp/nix-build-xmlsec-1.2.30.drv-0/xmlsec1-1.2.30/apps/xmlsec1 decrypt  --crypto openssl --crypto-config /tmp/xmlsec-crypto-config --keys-file /private/tmp/nix-build-xmlsec-1.2.30.drv-0/xmlsec1-1.2.30/tests/nist-aesgcm/keys-aes256-gcm.xml --output /tmp/testEnc.sh.20201030_201559-52277.tmp.2 /tmp/testEnc.sh.20201030_201559-52277.tmp
 I/O warning : failed to load external entity "/tmp/testEnc.sh.20201030_201559-52277.tmp"
func=xmlSecParseFile:file=parser.c:line=373:obj=unknown:subj=xmlCreateFileParserCtxt:error=5:libxml2 library function failed:filename=/tmp/testEnc.sh.20201030_201559-52277.tmp; xml error: 1549: failed to load external entity "/tmp/testEnc.sh.20201030_201559-52277.tmp
```
https://github.com/NixOS/nixpkgs/pull/102140#issuecomment-719774670

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102188
base-commit: 49ca6941c2a63910a9272f130c1d482ba96f3c56
