From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM not following default shell
Date: Sun, 03 Apr 2022 22:00:38 +0000
Message-ID: <167091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167091
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
LightDM is not following the default shell that is set in the nixos configuration.
The login shell is hardcoded as `bash` instead of using the default user shell of the first shell in `environment.shells`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use lightdm
2. start a session
3. check with htop the login shell that was used: bash
4. an alternative is to check the `/etc/passwd` file to see the user's assigned shell

### Expected behavior
LightDM should follow the default user shell or the first shell in `environment.shells` to avoid confusion for the user.
The user should not have to search through the source code to find out that he has to manually set `lightdm` user's shell to `pkgs.zsh`.
Furthermore, the user must use `lib.mkForce` to not use conflict.
Here is the relevant line (311):
https://github.com/NixOS/nixpkgs/blob/0aac710801aec4ba545527cf41a5706028fe6271/nixos/modules/services/x11/display-managers/lightdm.nix#L307-L312

### Additional context
it stems from a change that needed to be reverted after a pantheon upgrade:
https://github.com/NixOS/nixpkgs/commit/c134f6443a6a595b665f749fb79df8cd2519c029

### Notify maintainers
@davidak
I won't ping worldofpeace as if I remember correctly, he left the project :sparkles: :stuck_out_tongue_winking_eye: 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/nix/store/d9wpzgyjlpw1424kw2lyilah6690fnk3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167091
