From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages: 5.4 -> 5.10
Date: Mon, 29 Mar 2021 18:23:53 +0000
Message-ID: <117961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117961
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

The 5.10 series is the next longterm version of the linux kernel and
I've been using it on multiple x86_64 machines ever since it came out.

I think it is time to switch over the default now, so we get some
additional testing in time for NixOS 21.05.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [x] `boot.nix`
    ```
    /nix/store/0q8g4gzm25irhiv2j9m1kp0535warf12-vm-test-run-boot-bios-cdrom
    /nix/store/4nkdszk98139f515pm8fra77gjhsmd26-vm-test-run-boot-netboot-bios
    /nix/store/w4ydxjb0p84n6y1k6qmp5mx6hc1phpg2-vm-test-run-boot-bios-usb
    /nix/store/gc8nij0x5bn4xdaigwy1nblgdf18d9sn-vm-test-run-boot-uefi-cdrom
    /nix/store/a2wwz48904pqq8q20wcnc6v03qcbd24m-vm-test-run-boot-netboot-uefi
    /nix/store/xfw73f3hcnxfbqy45q9c37j10jw5c92f-vm-test-run-boot-uefi-usb
    ```
  - [ ] `installer.nix`
    - getting `error: interrupted by the user` already on master, even when the terminal running the tests is not focused/visible
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117961
base-commit: 7248f89da2dab8bca3a9f4f11d0407d0c8e25e89
