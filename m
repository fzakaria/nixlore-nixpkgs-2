From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [RFC22, RFC78] NixOS a la carte (proof of concept)
Date: Mon, 16 May 2022 22:23:37 +0000
Message-ID: <148456.c1128195918@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456#issuecomment-1128195918
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Tracking which changes have been cleaned up and merged**

Note to self: might want to bundle up some of the similar and simple changes, like module extractions and adding `imports`.

Things not to do:
 - Create an attribute set of NixOS modules. This would be premature as the set of relevant modules is yet to be determined.
 - Create more modules than necessary.
 - Blindly rebase. Make sure the refactors are clean.

The commits of this PR and their relation to derived PRs or vice versa:

- #153211
  - [x] 18672bf2751bbae1d7eeec59f5f82229b79b8873 lib.nixos: init
  - [x] 62e7f0eda1c5acf0beb13a00a23f577912a6b8eb nixos/nixpkgs.nix: Make independent
- https://github.com/NixOS/nixpkgs/pull/155892 (`pkgsModule`)
   - [x] dd6d8e3f0c38370ac8fb082ea7a3be06c949deed pkgs.nixosModule: init
   - [x] 56c283e5c8dfd4d8d5daa15dfa3896beef2ac012 nixos/etc.nix: Make independent
- [x] 7f129e32362b0eeb439c811ba286c2bbc79b151c nixos/build.nix: Make independent
- [x] 9b2af8673be82d48ce76c8c152de85ad921d26ba dockerTools: Add example of using NixOS' etc
- #199595
  - [x] 4ec415cff9bcbaef08e0d900406a5c7181e71881 nixos/top-level.nix: Make extensible
  - [x] 2bf147c7c798e7df033c0cd7af18e46eb9155f8b nixos/specialisation.nix: Extract module
  - [x] db05855521be357be0058e8318e7fba3d720b194 nixos/top-level.nix: Move configurationName to grub.nix
- [ ] https://github.com/NixOS/nixpkgs/pull/237040
  - [ ] baa96b8b592092af7700fe40700d3e12eb4f3a74 nixos/system-with-activation.nix: Extract module
- [ ] 8da928c46b6b8f0035d03939b6ff0eaa3b31ce08 nixos/bootable.nix: Extract module
- [ ] c78d41a3ead8fda3f7230d63f0d72fba77891a3f nixos: Move top-level stage2 def to stage-2.nix
- [ ] c8da2d49cffd9ba004f095afe12a8b8df30cc195 nixos: Move system.name logic to network-interfaces.nix
- [ ] c6ea188fb9ebaa5622f8976616549787b03c246c nixos/system-path-core.nix: Extract module
- [ ] dc2b3962c3de7d8f264d5a8b583f74c7dce3359a nixos/users-groups.nix: Make independent
- [ ] 42b59e3fa23d3b4c9831e4da8de3ddd462034b78 nixos/update-users-groups.pl: Fall back to root group for shadow
- [ ] b9cb1828875635c04c264653e2275b5bef2454f2 nixos: Move specialfs activation script to filesystems.nix
- [ ] 8313fd36f4e71da13ff516ba109862f7afa3fa83 nixos/top-level.nix: Make independent of systemd.package
- [ ] 87724859d07b45c35bb8e56dadc67c69eb9dbd3b nixos/user-profiles.nix: Extract module
- [ ] f2cd71449b87035f98ea7883e2e07b0a879627bf nixos/systemd-user-activation.nix: Extract module
- [ ] a7a1438c1539aef4f4b7ba4046be010359415565 nixos/top-level.nix: Make independent of boot modules
- [ ] 7c0c2e2842d1b7929ddca6bd8a3b015f58475da7 nixos: Add system.activation.externalActivationScript
- [ ] 413be2c77e68fde0476a9154387b2f14e18a2ba2 nixos/top-level.nix: Declare dependencies
- [ ] b692a9239abb5ff197835388b36dc2245530d864 nixos/users-groups.nix: Declare dependencies
- [ ] cc748856af6ce75af0ab802451f9980e4d327eca nixos/activation-script: Declare dependencies
- [ ] 226d20e3e775047aeb9dc2b91a298f9f2aedcd82 lib.nixos: Add users module
- [ ] 77e8c73303aa3a087f957893db3714540f7dd129 dockerTools.streamLayeredImage: Make robust against cd in fakeRootCommands
- [ ] bc6808e8987efceea6a0d0933a5083f6b351281d nixos/nixos-core.nix: Add etcActivation module
- [ ] eb3fc9a07da1eec35c6974a66eded9623136e6a7 dockerTools: Update etc example
- [x] 6adab4ce541a282d5a2a5bcc21c0e625d7b5ff20 nixos/top-level.nix: Add system.checks https://github.com/NixOS/nixpkgs/pull/231316
- [ ] 25093d76c8a283f56779cdbf82c51475f2dc2b40 nixos/binsh.nix: Extract module
- [ ] 2f3e9f4dde8d95254e9e2cfe08857dcde8356384 nixos/environment-variables.nix: Extract module
- [ ] d9e94baeec65057cb67d8ee023490a042dd8ce82 (hercules-ci/nixos-a-la-carte-poc-2) nixos/postgresql.nix: Split module, create container, test it

------

related changes
  - #156533
  - #156503
