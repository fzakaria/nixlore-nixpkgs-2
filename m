From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Thu, 13 Oct 2022 17:52:28 +0000
Message-ID: <195838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bumped semgrep and added an update script

I have a different issue that is blocking me from checking if the issue above is fixed:
I've added `tomli` but it's not picking it up when running semgrep scan
It's also supprising that the pip hook doesn't complain if I don't include `tomli` even though setup.py asks for it...

To reproduce follow the same steps as the issue above & see issues with finding `tomli`

---

Update:

now resolves #192149
setup.py was copying semgrep-core and had issues keeping or setting the executable bit.
rather than mess about trying to fix it I went with the more desirable solution of providing semgrep-core via wrapping rather than copying it around

the `tomli` issue seems to have disappeared.

tested with https://semgrep.dev/docs/writing-rules/rule-ideas/#ban-dangerous-apis
```
λ /some/dir/nixpkgs/result/bin/semgrep scan --config=rule.yaml .
Scanning 1 file.

Blocking Findings:

  tmp.js 
     react-dangerouslysetinnerhtml
        Setting HTML from code is risky because it’s easy to inadvertently expose your users to a
        cross-site scripting (XSS) attack.

          3┆ return <div dangerouslySetInnerHTML={createMarkup()} />;

Blocking Rules Fired:
   react-dangerouslysetinnerhtml


Ran 1 rule on 1 file: 1 finding.
```
cc: @SuperSandro2000

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195838
base-commit: c40e6aac68582002ef507e09b4e7d037665bce45
