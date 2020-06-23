From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/generic-extlinux-compatible: fix docbook syntax
Date: Tue, 23 Jun 2020 19:10:23 +0000
Message-ID: <91371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91371
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix invalid docbook syntax introduced by #91195.

  options-docbook.xml.drv-log
```log
intermediate.xml:772: parser error : Opening and ending tag mismatch: path-to-default-configuration line 769 and para
</para></nixos:option-description><para><emphasis>Type:</emphasis> string <empha
       ^
intermediate.xml:772: parser error : Opening and ending tag mismatch: para line 769 and nixos:option-description
</para></nixos:option-description><para><emphasis>Type:</emphasis> string <empha
                                  ^
intermediate.xml:774: parser error : Opening and ending tag mismatch: option-description line 769 and listitem
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                        ^
intermediate.xml:774: parser error : Opening and ending tag mismatch: listitem line 769 and varlistentry
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                                       ^
intermediate.xml:72188: parser error : Opening and ending tag mismatch: varlistentry line 769 and variablelist
      </filename></member></simplelist></listitem></varlistentry></variablelist>
                                                                               ^
intermediate.xml:72188: parser error : Opening and ending tag mismatch: variablelist line 769 and appendix
lename></member></simplelist></listitem></varlistentry></variablelist></appendix
                                                                               ^
intermediate.xml:72190: parser error : EndTag: '</' not found

^
unable to parse intermediate.xml
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91371
base-commit: f3d1942502f7895386e6b138c166aad67f10dcee
