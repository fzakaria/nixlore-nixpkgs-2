From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: colordiff should specify "banner=no" in /etc/colordiffrc
Date: Wed, 21 Jun 2023 16:15:37 +0000
Message-ID: <239022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239022
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently, colordiff spits out a noisy header each time it is run.
```
colordiff 1.0.21 (http://www.colordiff.org/)
(C)2002-2022 Dave Ewart, davee@sungate.co.uk
```

The banner can be suppressed by setting `banner=no` in `/etc/colordiffrc`
(Per https://github.com/daveewart/colordiff/issues/19)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install colordiff
2. Run a colordiff command

### Expected behavior
I believe the default configuration should be to suppress this banner as it's not relevant to the output of the diff.

### Screenshots
```diff
$ colordiff -u /etc/nixos/configuration.nix /etc/nixos/configuration.nix.new
colordiff 1.0.21 (http://www.colordiff.org/)
(C)2002-2022 Dave Ewart, davee@sungate.co.uk

--- /etc/nixos/configuration.nix        2023-06-21 11:59:20.224095783 -0400
+++ /etc/nixos/configuration.nix.new    2023-06-21 12:03:44.973968364 -0400
@@ -194,6 +194,7 @@
       element-desktop
       lens
       colordiff
+      wdiff
     ];
   };
```
### Notify maintainers
@r-ryantm @amjoseph-nixpkgs @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239022
