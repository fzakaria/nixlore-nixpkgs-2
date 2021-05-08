From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: Add support for building the Zink driver
Date: Sat, 08 May 2021 02:53:04 +0000
Message-ID: <122147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122147
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
I wanted to test out the new Zink driver, which implements OpenGL on top of Vulkan. However, it requires vulkan-loader to build.

###### Things done
Enable vulkan-loader when Zink is explicitally specified as a build target.
This does not change the derivation when using the default mesa configuration.
I tested that this builds and executes on x86_64-linux and i686-linux. I also verified that Zink (and other drivers like panfrost and swrast) build when cross-compiled with `crossSystem = "aarch64-linux"` and when compiled with qemu-aarch64 using `localSystem = "aarch64-linux"`. Unfortunately I do not have any ARM devices with a capable GPU so far.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122147
base-commit: bf139d83eca3ef5442aa875458193d44ddf9dc6c
