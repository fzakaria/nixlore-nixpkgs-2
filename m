From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5 applications broken on darwin
Date: Mon, 08 Aug 2022 00:03:30 +0000
Message-ID: <185615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185615
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Upon launch of any qt application it's icon appears in the dock, but no windows are opened. It will hang indefinitely and dock says "Application does not respond".

Bisecting, say, `wireshark` points to a88af94894f31e6cce358e49610a6fcb5b4f6f13 cc @willcohen
```
a88af94894f31e6cce358e49610a6fcb5b4f6f13 is the first bad commit
commit a88af94894f31e6cce358e49610a6fcb5b4f6f13
Author: Will Cohen <willcohen@users.noreply.github.com>
Date:   Wed Apr 13 15:27:00 2022 -0400

    qt5, libsForQt5: 5.12 -> 5.14 on darwin

 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build . -A wireshark`
2. `result/Applications/Wireshark.app`

### Expected behavior

Qt applications should work

### Additional context
The issue is not specific to wireshark.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: macOS 10.16 and on 10.14
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185615
