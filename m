From: "Andrew Barchuk" <andrew@raindev.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: patch afpd segfault
Date: Sat, 29 Oct 2022 12:51:30 +0000
Message-ID: <198453.patch.b95ca41aecfe@nixpkgs.nixlore.dev>
In-Reply-To: <198453@nixpkgs.nixlore.dev>
References: <198453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198453/commits/b95ca41aecfe15758d9466235ea42b91e872c909
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply a patch that fixes a segfault in afpd that happens on user log-in.
The segfault is reliably reproducible on my aarch64 (Raspberry Pi 4) nixos-22.05 and a macOS client.

The upstream PR: https://github.com/Netatalk/Netatalk/pull/174

The upstream issue: https://github.com/Netatalk/Netatalk/issues/175
---
 pkgs/tools/filesystems/netatalk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
index 9a68a6ef8d67..9801e255186d 100644
--- a/pkgs/tools/filesystems/netatalk/default.nix
+++ b/pkgs/tools/filesystems/netatalk/default.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
         "https://github.com/Netatalk/Netatalk/commit/916b515705cf7ba28dc53d13202811c6e1fe6a9e.patch";
       sha256 = "sha256-DAABpYjQPJLsQBhmtP30gA357w0Qn+AsnFgAeyDC/Rg=";
     })
+    (fetchpatch {
+      name = "fix-afpd-segfault.patch";
+      url = "https://github.com/Netatalk/Netatalk/commit/9d0c21298363e8174cdfca657e66c4d10819507b.patch";
+      sha256 = "sha256-a6kKUSOyMEz7gFg1KSeGnL1znu4TQx86tdn4DYH5r+E=";
+    })
   ];
 
   freeBSDPatches = [
