From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg_4: fix incorrect segment length in hls
Date: Mon, 05 Jul 2021 11:17:16 +0000
Message-ID: <129317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129317
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixed error:
```
npm[240713]: [peertube.localhost:80] 2021-07-05 00:35:32.102 error: Error in controller. {
npm[240713]:   "err": "RangeNotSatisfiableError: Range Not Satisfiable\n    at SendStream.error (/nix/store/lvm95kwj2v8m7jwbr19dv15bsaphq41j-peertube-server-yarn-modules-3.2.1/node_modules/send/index.js:270:31)\n    at SendStream.send (/nix/store/lvm95kwj2v8m7jwbr19dv15bsaphq41j-peertube-server-yarn-modules-3.2.1/node_modules/send/index.js:670:19)\n    at onstat (/nix/store/lvm95kwj2v8m7jwbr19dv15bsaphq41j-peertube-server-yarn-modules-3.2.1/node_modules/send/index.js:729:10)\n    at FSReqCallback.oncomplete (fs.js:193:5)"
npm[240713]: }
```
Revert ffmpeg patch "avformat/hlsenc: compute video_keyframe_size after write keyframe"

cc @mohe2015

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129317
base-commit: 406479e52dfc801bdcccc00410c5dc3ee0f79e17
