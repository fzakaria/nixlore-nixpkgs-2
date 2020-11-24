From: "hoppla20" <hoppla20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode opens empty file when using PCManFM
Date: Tue, 24 Nov 2020 11:26:58 +0000
Message-ID: <104759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104759
X-GitHub-Login: hoppla20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm using PCManFM as Filemanager and if I try to open a File with VSCode it only opens an empty file. (This issue is known: https://github.com/microsoft/vscode/issues/25987). To fix this the issue recommends to change `.../code %U` to `.../code %F` in the desktop file.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to open a file in PCManFM with VSCode

**Expected behavior**
File is opened in VSCode

**Screenshots**
![vscode-bug](https://user-images.githubusercontent.com/25618740/100087490-1c7a4000-2e4f-11eb-93a7-a12eec9f6c1c.png)
In VSCode I manullly opened the file `TEST` on the left and tried to open it with PCManFM. As you can see, %U tells PCManFM to return a URL, but VSCode doesn't know what to do with it. So `file:/tmp/test-vscode/TEST` will be converted to `~file:/tmp/test-vscode/TEST`.

**Additional context**
I'm not quite sure whether I'm the only one with this issue, I haven't seen any other issue explaining this same problem. But a friend of mine who I introduced to NixOS also had this Problem, so I'm probably not alone.

**Notify maintainers**

@eadwu
@synthetica

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
- host os: `Linux 5.4.77, NixOS, 21.03pre251971.a371c107116 (Okapi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.8`
- channels(root): `"home-manager, nixos-21.03pre251971.a371c107116, nixos-20.03-20.03.3258.86fa45b0ff1"`
- channels(vincentcui): `"home-manager, nixos-21.03pre249162.1dc37370c48"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- vscode
- vscodium
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104759
