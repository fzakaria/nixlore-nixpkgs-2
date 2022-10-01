From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electrum: fails to build on x86_64
Date: Sat, 01 Oct 2022 23:10:45 +0000
Message-ID: <193997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193997
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git checkout 7446e0b9ff66506be32c476aba8b39b90c958c1f`
2. `nix build './#electrum'`

### Build log
```
error: builder for '/nix/store/zlvi6a82yn1kaw7gnhar4qywl5pld9fw-electrum-4.3.2.drv' failed with exit code 1;
       last 10 log lines:
       > Executing pipInstallPhase
       > /build/Electrum-4.3.2/dist /build/Electrum-4.3.2
       > Processing ./Electrum-4.3.2-py3-none-any.whl
       > Requirement already satisfied: certifi in /nix/store/7c41mbz4wzybw51000006wh4am19i9nw-python3.10-certifi-2022.06.15/lib/python3.10/site-packages (from Electrum==4.3.2) (2022.6.15)
       > Requirement already satisfied: qdarkstyle>=2.7 in /nix/store/dmn14xr8kd0w2vqkkzwxnwr8r1s1k990-python3.10-qdarkstyle-3.1/lib/python3.10/site-packages (from Electrum==4.3.2) (3.1)
       > Requirement already satisfied: aiorpcx<0.23,>=0.22.0 in /nix/store/1gkapaa9aascq05xv32rs09q9lh2k7vw-python3.10-aiorpcx-0.22.1/lib/python3.10/site-packages (from Electrum==4.3.2) (0.22.1)
       > Requirement already satisfied: bitstring in /nix/store/qimannrqwa67wv5fk25mmgc3rwwn9kn5-python3.10-bitstring-3.1.9/lib/python3.10/site-packages (from Electrum==4.3.2) (3.1.9)
       > ERROR: Could not find a version that satisfies the requirement protobuf<4,>=3.12 (from electrum) (from versions: none)
       > ERROR: No matching distribution found for protobuf<4,>=3.12
       >
```
### Additional context
- nixpkgs electrum was recently updated 4.3.1 -> 4.3.2: <https://github.com/NixOS/nixpkgs/pull/193325>
- previously built fine on nixpkgs 2022-09-28 (854fdc68881791812eddd33b2fed94b954979a8e)

### Notify maintainers
- @prusnak
- @joachifm

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-21.11.337526.8b3398bc758"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
<!--
attempting ti bisect, but on a slow machine, and it looks like there's miscellaneous failures over this duration so not sure it'll bisect cleanly:
```console
$ git bisect log
git bisect start
# status: waiting for both good and bad commits
# bad: [7446e0b9ff66506be32c476aba8b39b90c958c1f] Merge pull request #193971 from r-ryantm/auto-update/fclones
git bisect bad 7446e0b9ff66506be32c476aba8b39b90c958c1f
# status: waiting for good commit(s), bad commit known
# good: [854fdc68881791812eddd33b2fed94b954979a8e] Merge pull request #193325 from prusnak/electrum
git bisect good 854fdc68881791812eddd33b2fed94b954979a8e
# bad: [5a18fc74cfb4fac3083efd8d7a18d000334a890f] Revert "python3Packages.billiard: 4.0.0 -> 4.0.2"
git bisect bad 5a18fc74cfb4fac3083efd8d7a18d000334a890f
# bad: [f30f2148a4ec0964d14589a5aea0d37469152058] python3Packages.crashtest: 0.3.1 -> 0.4.0
git bisect bad f30f2148a4ec0964d14589a5aea0d37469152058
# bad: [621930643371e84a2bff521ca1ebddc43d12abca] Merge pull request #190522 from anthonyroussel/bundler-2.3.22
git bisect bad 621930643371e84a2bff521ca1ebddc43d12abca
# bad: [9b929a72368025d25a049fcc2b57eb2decb8ac65] Merge pull request #189356 from r-ryantm/auto-update/nghttp3
git bisect bad 9b929a72368025d25a049fcc2b57eb2decb8ac65
```
-->

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193997
