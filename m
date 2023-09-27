From: "Serge Bazanski" <serge@nexantic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glasgow: fix on non-NixOS
Date: Wed, 27 Sep 2023 09:08:44 +0000
Message-ID: <257615.patch.4313be2faee3@nixpkgs.nixlore.dev>
In-Reply-To: <257615@nixpkgs.nixlore.dev>
References: <257615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257615/commits/4313be2faee31f9d43ffbe01b4fb8f59e42dbd23
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `packaging` dependency, `glasgow` fails to start on
non-NixOS systems (at least on Fedora).
---
 pkgs/tools/misc/glasgow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
index 2718fc49689f..470f4016e5dd 100644
--- a/pkgs/tools/misc/glasgow/default.nix
+++ b/pkgs/tools/misc/glasgow/default.nix
@@ -33,6 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     crc
     fx2
     libusb1
+    packaging
     pyvcd
     setuptools
   ];
