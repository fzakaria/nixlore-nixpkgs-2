From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/config/swap: improve randomEncrytion
Date: Fri, 05 May 2023 17:45:10 +0000
Message-ID: <230153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230153
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [X] Added NixOS test `swap-random-encryption` to cover new functionality.
  - [X] Ran tests that cover `swap` functionality as follows:

    ```sh
    TEST_ATTRS=()
    git grep -l swap -- nixos/tests | sed -e 's/^nixos\/tests\///' -e 's/\.nix$//' | egrep -v '(all-tests|installer)' | while read testName; do
      TEST_ATTRS+=("-A" "nixosTests.${testName}")
    done
    nix-build --no-link "${TEST_ATTRS[@]}"
    ```
    Obtained the outputs:
    ```
    /nix/store/y8g9ycm86vbbw15mka79kcg7ml7w28i1-vm-test-run-hibernate
    /nix/store/9zf86i79b8vmcy5bz687dk5rnz5fsgv0-vm-test-run-swap-ab_and_ctrl-as-shift
    /nix/store/gxy8s8wsiqk8j2xyc2kr306nxcvf9mh8-vm-test-run-misc
    /nix/store/s5nw96y3b189lkypsfvjs07l0xbklzic-vm-test-run-swap-file-btrfs
    /nix/store/61vykj8iw3qb64rp1wdjamyxf3jjmyg3-vm-test-run-swap-partition
    /nix/store/3jfg47da68mwfpa5lb1iyngm4lfzjmhz-vm-test-run-swap-random-encryption
    /nix/store/mbi6lakcrj4ndw8hr0m4h3x47ira410p-vm-test-run-zram-generator
    ```
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [X] (Module updates) Added a release notes entry if the change is significant
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230153
base-commit: 24685bcce906b2854f6eb0b57e7e30893f74f547
