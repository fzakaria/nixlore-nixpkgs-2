From: "meain" <meain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect timezone reported in logseq
Date: Mon, 20 Feb 2023 15:25:27 +0000
Message-ID: <217320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217320
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Timezone and as a result time reported in logseq seems to be incorrect. https://github.com/NixOS/nixpkgs/pull/205057 seems to be what has affected it. I initially suspected it was from use not copying over `locale` folder, but that does not seem to it. I suspect it is from changing to running using appimage instead of electron.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start logseq
2. Go to developer tools
3. Run `new Date()`

### Expected behavior
Timezone should be properly identified, and correct time reported.

### Notify maintainers

@LoveIsGrief @kilianar @weihua-lu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-60-generic, Ubuntu, 20.04.5 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(meain): `"home-manager-21.11, nixpkgs-22.05pre363562.30d3d79b7d3, stable-21.11.336824.ccb90fb9e11, unstable-22.05pre363562.30d3d79b7d3"`
 - channels(root): `"nixpkgs-22.05pre336690.f225322e3be"`
 - nixpkgs: `/home/meain/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217320
