From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale2: Disable weak crypt htpasswd test
Date: Sun, 26 Mar 2023 13:06:46 +0000
Message-ID: <223241.patch.4413ef0e0cc0@nixpkgs.nixlore.dev>
In-Reply-To: <223241@nixpkgs.nixlore.dev>
References: <223241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223241/commits/4413ef0e0cc0ca677f28f1ec99e1e6262cb94d9a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With our recent libxcrypt changes we don't support a lot of weak
algorithms any longer, which made this test fail.
---
 pkgs/servers/radicale/2.x.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/radicale/2.x.nix b/pkgs/servers/radicale/2.x.nix
index 737582d76319..7e86322e31c6 100644
--- a/pkgs/servers/radicale/2.x.nix
+++ b/pkgs/servers/radicale/2.x.nix
@@ -26,8 +26,12 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = with python3.pkgs; [
-    pytest-runner
-    pytest
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # uses unsupported crypt method
+    "test_htpasswd_crypt"
   ];
 
   meta = with lib; {
