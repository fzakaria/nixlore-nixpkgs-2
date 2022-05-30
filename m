From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/43] boofuzz: mark broken on x86_64-darwin
Date: Mon, 30 May 2022 12:21:02 +0000
Message-ID: <175472.patch.3f8c71eff268@nixpkgs.nixlore.dev>
In-Reply-To: <175472@nixpkgs.nixlore.dev>
References: <175472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175472/commits/3f8c71eff26877187743df936ccdd2865f0ed391
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f88f6a2c0868302a555534bd53d00461161087d)
---
 pkgs/tools/security/boofuzz/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/boofuzz/default.nix b/pkgs/tools/security/boofuzz/default.nix
index 572a9e888fd3..61ba2136d794 100644
--- a/pkgs/tools/security/boofuzz/default.nix
+++ b/pkgs/tools/security/boofuzz/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , fetchFromGitHub
 , python3
 }:
@@ -50,5 +51,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/jtpereyda/boofuzz";
     license = with licenses; [ gpl2Plus ];
     maintainers = with maintainers; [ fab ];
+    # FAILED unit_tests/test_monitors.py::TestProcessMonitor::test_set_options_persistent
+    broken = (stdenv.isDarwin && stdenv.isx86_64);
   };
 }
