From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sway: add postSessionCommands
Date: Wed, 09 Jun 2021 06:09:30 +0000
Message-ID: <126313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126313
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

tested with
```
disabledModules = [ "programs/sway.nix" ];

imports = let
  pkgsArtturin = builtins.fetchTarball {
    url = "https://github.com/Artturin/nixpkgs/archive/e2cb7cc64376e79b5e3aa0205fef4802f12f7dc3.tar.gz";
    sha256 = "08npq9awcd5w296jminbrz63vv6r1h4y1hkz3a1ysa6qm0n2qvl9";
  };
in [
  (import "${pkgsArtturin}/nixos/modules/programs/sway.nix")
];

nixpkgs.overlays = let
    pkgsArtturin = pkgs.fetchFromGitHub {
    owner = "Artturin";
    repo = "nixpkgs";
    rev = "e2cb7cc64376e79b5e3aa0205fef4802f12f7dc3";
    sha256 = "08npq9awcd5w296jminbrz63vv6r1h4y1hkz3a1ysa6qm0n2qvl9";
  };
    sway-overlay = self: super: {
      sway = super.callPackage "${pkgsArtturin}/pkgs/applications/window-managers/sway/wrapper.nix" { };
    };
  in
  [
    sway-overlay 
  ];

  programs.sway = {
    enable = true;
    postSessionCommands = ''
      echo "a test" > /home/USER/ifexists-then-it-works
    '';
    wrapperFeatures.gtk = true;
  };
```
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126313
base-commit: db966f24946928e348f2332cf96aa18febd61f1d
