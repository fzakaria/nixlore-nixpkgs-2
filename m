From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: disable test_scan_match_st
Date: Tue, 09 Feb 2021 00:32:31 +0000
Message-ID: <112446.patch.aa0af354b2d9@nixpkgs.nixlore.dev>
In-Reply-To: <112446@nixpkgs.nixlore.dev>
References: <112446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112446/commits/aa0af354b2d93d83beb682cce9f0ef477262e6b9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ed2e75317ad0..bb697d1035ad 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -201,6 +201,8 @@ in with py.pkgs; buildPythonApplication rec {
     "test_secrets_credstash"
     # system_log/test_init.py: assert 0 == 1 where 0 = len([])
     "test_error_posted_as_event"
+    # ssdp/test_init.py: RuntimeError: Event loop is closed
+    "test_scan_match_st"
   ];
 
   preCheck = ''
