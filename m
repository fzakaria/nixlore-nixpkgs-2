From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doas: fails with a "doas: not installed setuid" error
Date: Tue, 29 Sep 2020 14:05:52 +0000
Message-ID: <99101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99101
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `doas ${command}` fails with a message "doas: not installed setuid" displayed on terminal. The error message means that [the effective UID obtained by `geteuid` is not 0 (root)](https://github.com/Duncaen/OpenDoas/blob/v6.6.1/doas.c#L325-L326), which indicates that the executable is intended to be installed with the setuid bit set.

I have confirmed that `doas -C /etc/doas.conf` works as expected as the command checks the configuration file and exits before the `if (geteuid())` statement.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `echo permit nopass :wheel | sudo tee -a /etc/doas.conf`.
2. Run `nix-shell -p doas --run "doas -C /etc/doas.conf"`.
3. Run `nix-shell -p doas --run "doas true"`.

**Expected behavior**
The `nix-shell` commands in 2. and 3. exits with no output.

**Screenshots**
![image](https://user-images.githubusercontent.com/167209/94565481-3ca0df00-02a4-11eb-83c7-e036b80885d6.png)

**Notify maintainers**
@cole-h and @cstrahan 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.12, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre-git"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - doas
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99101
