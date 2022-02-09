From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib Qt backend does not work on Wayland
Date: Wed, 09 Feb 2022 17:19:01 +0000
Message-ID: <158806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158806
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot start the Qt backend on matplotlib on Wayland. The following errors are thrown:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
```

Probably qtwayland (and also something like qtxcb?) is missing as a dependency. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/vlc/default.nix which had the same issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install matplotlib using `matplotlib = super.matplotlib.override { enableQt = true; };`
2. Try simple plot script `python3 -c "import matplotlib.pyplot as plt; plt.figure()"`

### Expected behavior
Plotting works on Qt natively on Wayland

### Screenshots
-

### Additional context
-
### Notify maintainers
@lovek323 @veprbl 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.95, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158806
