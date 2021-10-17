From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] libressl_3_2: add patch for CVE-2021-41581
Date: Sun, 17 Oct 2021 21:19:00 +0000
Message-ID: <142029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142029
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2021-41581

This introduces a patch added to `master` in #139545.

I'm not sure what to do about `libressl_3_1` here, because I'm fairly sure the vulnerable code just doesn't exist in 3.1, only introduced in https://github.com/openbsd/src/commit/d27446ede9e6006e354c72686f0ad11f1219b733. But I'd say I'm only 99% certain there so I'm not sure we should just decide it's not vulnerable based on me and my opinion. Even if we did, people with automated scanning tools would pick 3.1.5 up as "vulnerable" as the various CVE databases don't consider this vulnerability to have a "start version".

`libressl_3_1` doesn't actually appear to be used by anything in 21.05 currently, so I would probably be able to mark it as `knownVulnerabilities` without affecting any other packages.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142029
base-commit: 0d05030c80c55ded41d8097734b91aa3935bb8a3
