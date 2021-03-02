From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyper: add required libraries to library path
Date: Tue, 02 Mar 2021 09:05:10 +0000
Message-ID: <114820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114820
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

hyper was unable to run and resulted in the following error:

```
/nix/store/n7y10kx18wpw3asm4zhansw819kdfznx-hyper-3.0.2/bin/hyper: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory
```

ldd showed:

```
ldd /nix/store/n7y10kx18wpw3asm4zhansw819kdfznx-hyper-3.0.2/bin/hyper
...
	libnode.so => not found
...
	libgtk-3.so.0 => not found
	libgdk-3.so.0 => not found
...
	libatk-bridge-2.0.so.0 => not found
...
	libffmpeg.so => not found
...
```

I added the missing libraries and also added $out/opt/hyper to the library path to make sure it can find libnode and libffmpeg.

After these changes hyper was able to run on my system.

I also run nixfmt, so the file was formatted accordingly.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114820
base-commit: 5c99d24d1ecc148bb9cb3bea8beb5f9e1ee4388b
