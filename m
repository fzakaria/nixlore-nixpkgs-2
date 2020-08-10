From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Mon, 10 Aug 2020 15:09:51 +0000
Message-ID: <95089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This should be targeted against `21.03` or a later release.

Upstream ChangeLog: https://sourceware.org/pipermail/libc-announce/2020/000029.html
Hydra Jobset: https://hydra.nixos.org/jobset/nixpkgs/glibc-232

I already tested a few packages (including several `gcc` versions and `llvm7`) on the [aarch64 community builder](https://github.com/nix-community/aarch64-build-box/) and on my personal `x86_64-linux` builder.

Please note that this is targeted against `staging-next` on purpose. This makes it easier to find new regressions when comparing against the [`staging-next`](https://hydra.nixos.org/jobset/nixpkgs/staging-next) jobset on Hydra.

###### Things done

- [x] Create Hydra jobset (cc @vcunat @FRidh, I guess we can reuse the config of https://hydra.nixos.org/jobset/nixpkgs/glibc-231) 
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [ ] Retarget against `upstream/staging` before merging.
- [ ] Mention sunrpc removal in release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95089
base-commit: 2e075ba96c57dacec742f08636fecce11e8f5223
