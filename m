From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spacevim: onboarding script errors
Date: Thu, 21 Jan 2021 23:06:39 +0000
Message-ID: <110407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110407
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Each time spacevim is started, the "startify" onboarding prompt is displayed, followed by an error message.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix run nixpkgs#spacevim`
2. see prompt
3. press `1` (or `2` or `enter`)
4. script fails to proceed
5. exit (`space` `q` `q`)
6. start over to confirm the bug persists

**Expected behavior**
The prompt should be shown at most once at first startup. Upstream behavior would be to show it once and save `init.toml` in the user's home directory, nixified behavior would be to never show this and get customized configuration information from the derivation.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![Capture d’écran de 2021-01-21 23-45-20](https://user-images.githubusercontent.com/15657735/105421769-f00e5480-5c42-11eb-8820-988f45059e07.png)
![Capture d’écran de 2021-01-21 23-47-07](https://user-images.githubusercontent.com/15657735/105421824-02888e00-5c43-11eb-9602-6f1c3f796962.png)

**Additional context**

Inspection reveals that the [spacevim derivation](https://github.com/NixOS/nixpkgs/blob/3893d6c6d76ca2b51ef3694a6c0f27dc8eb01ef5/pkgs/applications/editors/spacevim/default.nix#L13) sets `$SPACEVIMDIR` to point to the generated toml *file* instead of a directory containing it. One approach would be to synthesize that directory with a small derivation.

AFAICT `$SPACEVIMDIR` does not host anything else but I could be mistaken. That being said, [upstream says](https://github.com/SpaceVim/SpaceVim/blob/29b3dcc45ec728668b059a50119298300a41f15c/docs/documentation.md#custom-configuration) it gets added to `&runtimepath` ([code](https://github.com/SpaceVim/SpaceVim/blob/71754c14ab7f3371567086800de387fd86f72c62/autoload/SpaceVim/custom.vim#L238)) so this could be used to symlink plugins maybe...?

The error message is
```
Error detected while processing function SpaceVim#custom#autoconfig[6]..<SNR>202_menu[39]..<SNR>42_basic_mode[4]..<SNR>42_write_to_config:
line   11:
E739: Cannot create directory: /nix/store/9z5j460l405caisaw7n4lf0crbjd7pcb-init.toml

```
Also [referenced](https://github.com/NixOS/nixpkgs/pull/93365#issuecomment-742207109) last month.

**Notify maintainers**

@fzakaria

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 20.09.20210121.2eaeea7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `""`
 - channels(louis): `""`
 - nixpkgs: `/nix/store/1hc9xw84dnm3dbkvj32nk3g5sy37gcil-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - spacevim
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110407
