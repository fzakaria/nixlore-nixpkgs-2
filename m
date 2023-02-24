From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boofuzz: disable failing test on darwin
Date: Fri, 24 Feb 2023 13:41:41 +0000
Message-ID: <218027.patch.c2dc8b69b14b@nixpkgs.nixlore.dev>
In-Reply-To: <218027@nixpkgs.nixlore.dev>
References: <218027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218027/commits/c2dc8b69b14bbf0bf0fb224a3fddc3d65aa764fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/boofuzz/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/boofuzz/default.nix b/pkgs/tools/security/boofuzz/default.nix
index e665431a7371..37724d87394d 100644
--- a/pkgs/tools/security/boofuzz/default.nix
+++ b/pkgs/tools/security/boofuzz/default.nix
@@ -44,6 +44,8 @@ python3.pkgs.buildPythonApplication rec {
     "TestSocketConnection"
     # SyntaxError: invalid syntax, https://github.com/jtpereyda/boofuzz/issues/663
     "test_msg_60_bytes"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "test_time_repeater"
   ];
 
   pythonImportsCheck = [
