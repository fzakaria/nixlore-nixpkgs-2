From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox sources update script error
Date: Fri, 04 Jun 2021 12:33:20 +0000
Message-ID: <125662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125662
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was wanting to update the `firefox-devedition-bin-unwrapped` sources since they're quite out of date and so I tried running the update script, but it errored out with the log below. Perhaps the pubkey needs to be updated since it's now [hardcoded](https://github.com/NixOS/nixpkgs/commit/2b44f5640bf07a14dcb8c0dd5b8c410f205a4f09).

**To Reproduce**
Steps to reproduce the behavior:
1. `git clone https://github.com/nixos/nixpkgs.git`
2. `cd nixpkgs`
3. `nix-shell maintainers/scripts/update.nix --argstr package firefox-devedition-bin-unwrapped`

**Expected behavior**
Expected `pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix` to be updated.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Error log:
```
--- SHOWING ERROR LOG FOR firefox-devedition-bin-unwrapped-85.0b6 ----------------------

+ pushd pkgs/applications/networking/browsers/firefox-bin
++ mktemp -d
+ HOME=/run/user/1000/tmp.cEVdQ0kylx
++ mktemp -d
+ export GNUPGHOME=/run/user/1000/tmp.vD7lNh2xBw
+ GNUPGHOME=/run/user/1000/tmp.vD7lNh2xBw
+ gpg --import /nix/store/rp5vgjkyz6naiga5fl7sfs9gzr6a78kh-mozilla.asc
gpg: keybox '/run/user/1000/tmp.vD7lNh2xBw/pubring.kbx' created
gpg: /run/user/1000/tmp.vD7lNh2xBw/trustdb.gpg: trustdb created
gpg: key 61B7B526D98F0353: public key "Mozilla Software Releases <release@mozilla.com>" imported
gpg: Total number processed: 1
gpg:               imported: 1
++ mktemp
+ tmpfile=/run/user/1000/tmp.1faj2ArsM0
+ url=http://archive.mozilla.org/pub/devedition/releases/
++ xidel -s http://archive.mozilla.org/pub/devedition/releases/ --extract //a
++ sed 's/.$//'
++ grep '^[0-9]'
++ grep -e 'b\([[:digit:]]\|[[:digit:]][[:digit:]]\)$'
++ grep -v funnelcake
++ sort --version-sort
++ tail -1
+ version=90.0b3
+ curl --silent -o /run/user/1000/tmp.cEVdQ0kylx/shasums http://archive.mozilla.org/pub/devedition/releases/90.0b3/SHA256SUMS
+ curl --silent -o /run/user/1000/tmp.cEVdQ0kylx/shasums.asc http://archive.mozilla.org/pub/devedition/releases/90.0b3/SHA256SUMS.asc
+ gpgv --keyring=/run/user/1000/tmp.vD7lNh2xBw/pubring.kbx /run/user/1000/tmp.cEVdQ0kylx/shasums.asc /run/user/1000/tmp.cEVdQ0kylx/shasums
gpgv: can't allocate lock for '/run/user/1000/tmp.vD7lNh2xBw/pubring.kbx'
gpgv: Signature made Thu 03 Jun 2021 10:48:30 PM UTC
gpgv:                using RSA key 4360FE2109C49763186F8E21EBE41E90F6F12F6D
gpgv: Can't check signature: No public key


--- SHOWING ERROR LOG FOR firefox-devedition-bin-unwrapped-85.0b6 ----------------------
```
**Notify maintainers**

@taku0 @lovesegfault

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.7, NixOS, 21.11pre292748.6933d068c5d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(skykanin): `""`
 - channels(root): `"nixos-21.11pre292748.6933d068c5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125662
