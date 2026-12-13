From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meteorjson: disable `test_deep_loads_with_small_stack`
Date: Sun, 13 Dec 2026 12:34:33 +0000
Message-ID: <601828.patch.3dfa73a31bf6@nixpkgs.nixlore.dev>
In-Reply-To: <601828@nixpkgs.nixlore.dev>
References: <601828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601828/commits/3dfa73a31bf61b3e01cba24f89d656bf5f6178a5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/357381475/step/2/log

Locally reproducing the test failure shows that the segfault already
happens at import time. A stack size limit of 96K seems very low for
running Python in general, and the actual stack usage can vary depending
on various factors, so I don't think this test is very useful for us.
---
 pkgs/development/python-modules/meteorjson/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/meteorjson/default.nix b/pkgs/development/python-modules/meteorjson/default.nix
index 8ad10adb676e..95248453dd03 100644
--- a/pkgs/development/python-modules/meteorjson/default.nix
+++ b/pkgs/development/python-modules/meteorjson/default.nix
@@ -55,6 +55,10 @@ buildPythonPackage (finalAttrs: {
     pytz
   ];
 
+  disabledTests = [
+    "test/test_issue19.py::test_deep_loads_with_small_stack"
+  ];
+
   meta = {
     changelog = "https://github.com/trailofbits/meteorjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Fast Python JSON library";
