From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Sat, 25 Mar 2023 02:47:22 +0000
Message-ID: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

1password allows you to store your ssh keys within your password vault. I have it enabled, and the following in my `~/.ssh/config` as per 1password docs.
```
Host *
	IdentityAgent ~/.1password/agent.sock
```
When I attempt to use the key (ssh connection, git pull over ssh, the `gh` cli tool), I get a pop-up (in gnome from 1password) that states:
```
1Password is trying to allow ".kgx-wrapped" to use the key "main-ssh-key" for ssh
```
(main-ssh-key is the name of the entry in 1password).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Installed `_1password` and `_1password-gui` at the user level
2. Opened the GUI, enabled the ssh key options under developer
![image](https://user-images.githubusercontent.com/10782881/227682692-ae81af7f-ad37-4194-bf95-a37e33d17e56.png)
3. `gh repo clone bashfulrobot/nixos`
4. popup occurs where I can `allow access`, or `cancel`. I press `allow`, and then nothing happens and the action fails with an access denied.

### Expected behavior

- my repo should have cloned.

### Notify maintainers

@maxeaubrey . 🙂

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05.20230318.1603d11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Thanks to all!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222991
