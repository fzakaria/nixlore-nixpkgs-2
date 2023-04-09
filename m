From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail-riscv-rv32,sail-riscv-rv64: fix build on darwin
Date: Sun, 09 Apr 2023 18:08:17 +0000
Message-ID: <225346.c1501183398@nixpkgs.nixlore.dev>
In-Reply-To: <225346@nixpkgs.nixlore.dev>
References: <225346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225346#issuecomment-1501183398
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MacOS 13.4 Beta (22F5027f) (`aarch64-darwin`):
```shell
$ nix build .#sail-riscv-rv32 .#sail-riscv-rv64                                                                                                                                                                                                                                                                                                                                                                                                                                                          
error: builder for '/nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > (cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o ast.lem -picky_multiple_parses true ../../language/sail.ott)
       > Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
       > (cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o jib.lem -picky_multiple_parses true ../../language/jib.ott)
       > Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
       > installing
       > Installing /nix/store/q1yj9z261272zr6qpgxmp10q720hi072-ocaml4.14.1-sail-0.15/lib/ocaml/4.14.1/site-lib/libsail/Libsail_sites.ml
       > Error: Program codesign not found in the tree or in PATH
       > Hint: codesign should be part of the macOS installation
       For full logs, run 'nix log /nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv'.
error: 1 dependencies of derivation '/nix/store/02irmylk1q44i9swz11r44vj9w3bhc40-sail-riscv-0.5.drv' failed to build
```
```shell
$ nix log /nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv                                                                                                                                                                                                                                                                                                                                                                                                                          
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/qh1y634sbqzi1jlv8rdvijy9m1ga5xgn-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Done: 47% (11/23, 12 left) (jobs: 0)^M                                    ^MDone: 47% (11/23, 12 left) (jobs: 0)^M                                    ^MDone: 13% (65/492, 427 left) (jobs: 0)^M                                      ^MDone: 13% (65/492, 427 left) (jobs: 0)^M                                      ^MDone: 37% (249/668, 419 left) (jobs: 1)^M                                       ^MDone: 37% (249/668, 419 left) (jobs: 1)^M                                       ^MDone: 34% (286/>
Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
Done: 62% (764/1226, 462 left) (jobs: 4)^M                                        ^MDone: 62% (771/1229, 458 left) (jobs: 4)^M                                        ^MDone: 62% (771/1229, 458 left) (jobs: 4)^M                                        ^MDone: 62% (780/1243, 463 left) (jobs: 4)^M                                        ^MDone: 62% (780/1243, 463 left) (jobs: 4)^M                                        ^M(cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj823>
Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
Done: 62% (780/1243, 463 left) (jobs: 4)^M                                        ^MDone: 62% (783/1243, 460 left) (jobs: 2)^M                                        ^MDone: 62% (783/1243, 460 left) (jobs: 2)^M                                        ^MDone: 62% (783/1243, 460 left) (jobs: 2)^M                                        ^MDone: 62% (783/1243, 460 left) (jobs: 2)^M                                        ^MDone: 62% (783/1243, 460 left) (jobs: 2)^M                             >
installing
Installing /nix/store/q1yj9z261272zr6qpgxmp10q720hi072-ocaml4.14.1-sail-0.15/lib/ocaml/4.14.1/site-lib/libsail/Libsail_sites.ml
Error: Program codesign not found in the tree or in PATH
Hint: codesign should be part of the macOS installation
```
Result of `nix-build -A sail-riscv-rv32`
```shell
$ nix-build -A sail-riscv-rv32                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
these 2 derivations will be built:
  /nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv
  /nix/store/lmfbdzvqfy6wyf0g5hq2lmk1a0fi0h2a-sail-riscv-0.5.drv
building '/nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv'...
unpacking sources
unpacking source archive /nix/store/qh1y634sbqzi1jlv8rdvijy9m1ga5xgn-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
(cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o ast.lem -picky_multiple_parses true ../../language/sail.ott)
Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
(cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o jib.lem -picky_multiple_parses true ../../language/jib.ott)
Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
installing
Installing /nix/store/q1yj9z261272zr6qpgxmp10q720hi072-ocaml4.14.1-sail-0.15/lib/ocaml/4.14.1/site-lib/libsail/Libsail_sites.ml
Error: Program codesign not found in the tree or in PATH
Hint: codesign should be part of the macOS installation
error: builder for '/nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > (cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o ast.lem -picky_multiple_parses true ../../language/sail.ott)
       > Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
       > (cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o jib.lem -picky_multiple_parses true ../../language/jib.ott)
       > Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
       > installing
       > Installing /nix/store/q1yj9z261272zr6qpgxmp10q720hi072-ocaml4.14.1-sail-0.15/lib/ocaml/4.14.1/site-lib/libsail/Libsail_sites.ml
       > Error: Program codesign not found in the tree or in PATH
       > Hint: codesign should be part of the macOS installation
       For full logs, run 'nix log /nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv'.
error: 1 dependencies of derivation '/nix/store/lmfbdzvqfy6wyf0g5hq2lmk1a0fi0h2a-sail-riscv-0.5.drv' failed to build
```
Result of `nix-build -A sail-riscv-rv64`
```shell
$ nix-build -A sail-riscv-rv64                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
these 2 derivations will be built:
  /nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv
  /nix/store/02irmylk1q44i9swz11r44vj9w3bhc40-sail-riscv-0.5.drv
building '/nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv'...
unpacking sources
unpacking source archive /nix/store/qh1y634sbqzi1jlv8rdvijy9m1ga5xgn-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
(cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o ast.lem -picky_multiple_parses true ../../language/sail.ott)
Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
(cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o jib.lem -picky_multiple_parses true ../../language/jib.ott)
Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
installing
Installing /nix/store/q1yj9z261272zr6qpgxmp10q720hi072-ocaml4.14.1-sail-0.15/lib/ocaml/4.14.1/site-lib/libsail/Libsail_sites.ml
Error: Program codesign not found in the tree or in PATH
Hint: codesign should be part of the macOS installation
error: builder for '/nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > (cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o ast.lem -picky_multiple_parses true ../../language/sail.ott)
       > Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
       > (cd _build/default/src/lib && /nix/store/xcyis01x17vy0czjfcq5lx2j2wj82394-ott-0.33/bin/ott -sort false -generate_aux_rules true -o jib.lem -picky_multiple_parses true ../../language/jib.ott)
       > Ott version 0.33   distribution of Mon 16 Jan 15:32:01 GMT 2023
       > installing
       > Installing /nix/store/q1yj9z261272zr6qpgxmp10q720hi072-ocaml4.14.1-sail-0.15/lib/ocaml/4.14.1/site-lib/libsail/Libsail_sites.ml
       > Error: Program codesign not found in the tree or in PATH
       > Hint: codesign should be part of the macOS installation
       For full logs, run 'nix log /nix/store/bzafvlp8649ibgxgzw7qvyjprc13j9yz-ocaml4.14.1-sail-0.15.drv'.
error: 1 dependencies of derivation '/nix/store/02irmylk1q44i9swz11r44vj9w3bhc40-sail-riscv-0.5.drv' failed to build
```
