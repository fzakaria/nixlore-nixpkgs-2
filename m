From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Jibri module
Date: Wed, 29 Sep 2021 18:06:10 +0000
Message-ID: <139948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am working on [packaging jitsi](https://github.com/ngi-nix/ngi/issues/197) and all of its sub-components (including jibri) as part of the Summer of Nix 2021 program. There is also an open request for packaging jibri issue #132623 for which a package has been merged but not a module. This PR should be sufficient to close that issue. As I specified in the relevant commit messages, most of the code in this PR was written by @puckipedia for [nixcon-video-infra](https://github.com/nixcon/nixcon-video-infra) 2020. We have not been in communication yet about this PR but if she's reading this, any comments or suggestions are welcome!

###### Things done

This module as been successfully deployed and tested on a jitsi-meet instance with default configs, recording one hour long conference with four participants as well as multiple smaller recordings. The instance ran on a VM with 8GB of memory, with maximum memory usage during the call of around 4.5GB. Testing has been done with both the default config from `services.jitsi-meet.jibri.enable`, as well a more manual reimplementation of the same config directly using the options provided `services.jibri`. Both of tests required that jibri run on the same host that is also running jitsi-meet. I'm making this PR now because I think this is a reasonable default for nixpkgs, however the [jibri docs](https://github.com/jitsi/jibri#what-is-jibri) say that it is "intended to be run on a separate machine (or a VM)". It seems that this deployment of jitsi-meet and jibri to different hosts would require a refactoring of both the jibri module and the jibri-related elements of the jitsi-meet module (especially related to hostnames and passwords) which doesn't seem necessary for this PR to be merged.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139948
base-commit: f220223a16f3e07e95879ba518cee3bf0acf3785
