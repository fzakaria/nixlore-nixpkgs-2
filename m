From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nsncd: 23.05 regression compared to 22.11
Date: Tue, 28 Feb 2023 14:30:00 +0000
Message-ID: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In 23.05 `nsncd` is enabled by default.
However we have found this seems to have changed in a breaking manner a behavior in one of our NixOS machines (CI runner).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have this NixOS configuration for a `nixos-22.11` version
```nix
{
  security.sudo.enable = true;
  services.openssh.passwordAuthentication = false;
  security.sudo.wheelNeedsPassword = false;
}
```
2. SSH into the machine
3. You can run `sudo` commands, e.g. `sudo ls` or `sudo su`
4. Have the same NixOS configuration but for a `nixos-unstable` version
5. SSH into the machine
6. :boom: You cannot `sudo`:
```
sudo: PAM account management error: User not known to the underlying authentication module
sudo: a password is required
```
7. Add `services.nscd.enableNsncd = false;` to your NixOS configuration
8. SSH into the machine
9. `sudo` commands work

### Expected behavior
Either the same configuration should work in `nixos-unstable`/`nixos-23.05` (once it exists), or this breaking change / a migration guide should be added in https://nixos.org/manual/nixos/unstable/release-notes.html#sec-release-23.05-incompatibilities

### Additional context
I don't know if any of this is relevant, but just in case:
* the machine is a GCP VM instance
* the deployment is done via Terraform
* we SSH using https://console.cloud.google.com/ which drops us in a browser shell
* the user with which GCP SSHs us into the machine is not present in `/etc/passwd` nor in `users.users` in the NixOS configuration

### Notify maintainers
As I don't really know what is the problem (documentation, code, other?) I am unsure who to ping :neutral_face: 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

* Git revision of the `nixos-22.11` version: 6a0d2701705c3cf6f42c15aa92b7885f1f8a477f
* Git revision of the `nixos-unstable` version: 7f5639fa3b68054ca0b062866dc62b22c3f11505

CC @yorickvP

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218813
