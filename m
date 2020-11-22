From: "TinHead" <TinHead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-stable fails to start with missing libxkbcommon.so.0
Date: Sun, 22 Nov 2020 09:16:24 +0000
Message-ID: <104575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104575
X-GitHub-Login: TinHead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After last nixos stable ubptate google-chrome-stable fails to start with error:
```sh
/nix/store/q7q6i1pjnii80flg4a0k38fh4kychsvd-google-chrome-87.0.4280.66/share/google/chrome/google-chrome: error while loading shared libraries: libxkbcommon.so.0: cannot open shared object file: No such file or directory
```
**To Reproduce**
Steps to reproduce the behavior:
1. Start a shell `$ nix-shell -p google-chrome --pure`
2. Run it: `[nix-shell:~]$ google-chrome-stable`
3. Profit: `/nix/store/q7q6i1pjnii80flg4a0k38fh4kychsvd-google-chrome-87.0.4280.66/share/google/chrome/google-chrome: error while loading shared libraries: libxkbcommon.so.0: cannot open shared object file: No such file or directory`

**Expected behavior**
Should start without errors

**Screenshots**

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1889.58f9c4c7d3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1889.58f9c4c7d3a"`
 - channels(razvan): `"home-manager, unstable-21.03pre252083.2deeb58f494"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
Issue seems related to https://github.com/NixOS/nixpkgs/issues/101782

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104575
