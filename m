From: "bootstrap-prime" <bootstrap-prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom (text editor) crashes when attempting to use the open-file dialogue
Date: Tue, 21 Jul 2020 19:10:19 +0000
Message-ID: <93605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93605
X-GitHub-Login: bootstrap-prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Atom (the text editor by github) crashes when attempting to open a file with the open-file dialogue. When opening a file with atom from the terminal, atom functions as expected.

**To Reproduce**
1. Install nixos.atom v 1.42.0 with electron v 4.2.7
2. Run atom
3. Attempt to open a file, observe the crash.

**Expected behavior**
Opening a file in atom with the open-file dialogue should bring up the open-file dialogue and allow the creation of or opening of a file.

**Additional context**
```
[self]$ atom test.txt

[self]$ /nix/store/06v3mmk4c0w5knl1p3mxlywdmb0ry7xb-atom-1.42.0/bin/.atom-wrapped: line 192:  9807 Trace/breakpoint trap   (core dumped) nohup "$ATOM_PATH" --executed-from="$(pwd)" --pid=$$ "$@" > "$ATOM_HOME/nohup.out" 2>&1
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"

(atom:9807): GLib-GIO-ERROR **: 16:54:31.619: No GSettings schemas are installed on the system
```
**Notify maintainers**

@chkno @offlinehacker @NeQuissimus @ysndr

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.48, NixOS, 20.03.2349.6460602eec5 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(bootstrap): `"home-manager"`
 - channels(root): `"nixos-20.03.2349.6460602eec5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.atom, nixpkgs.atom-beta
# a list of nixos modules affected by the problem
module: N/A
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93605
