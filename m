From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gzip package is missing zless
Date: Sun, 21 Aug 2022 08:10:37 +0000
Message-ID: <187697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187697
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS's gzip 1.11 contained `zless`, but gzip 1.12 does not.

### Steps To Reproduce

```
# zless
The program 'zless' is not in your PATH. You can make it available in an ephemeral shell by typing:
  nix-shell -p gzip

# nix-shell -p gzip
[nix-shell:~/code/system/nixpkgs]$ zless
The program 'zless' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p gzip

$ cat /etc/lsb-release
DISTRIB_CODENAME=quokka
DISTRIB_DESCRIPTION="NixOS 22.05 (Quokka)"
DISTRIB_ID=nixos
DISTRIB_RELEASE="22.05"
LSB_VERSION="22.05 (Quokka)"
```

### Additional context

This was probably caused by https://git.savannah.gnu.org/cgit/gzip.git/commit/?id=2fa0edbe051634f33687572c68fefc150ca3d499

### Notify maintainers



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.18-zen, NixOS, 22.05 (Quokka), 22.05.git.107710c2526`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187697
