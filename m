From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/66] python3Packages.a2a-sdk: disable grpc tests on darwin
Date: Sun, 13 Dec 2026 20:12:54 +0000
Message-ID: <601992.patch.98261b4288a6@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/98261b4288a646349009ccbcb38d33e18b348c1c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/a2a-sdk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index 66fd2ea53119..5f0d169fc9d6 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -128,6 +128,10 @@ buildPythonPackage (finalAttrs: {
     "test_notification_triggering_with_in_message_config_e2e"
     "test_notification_triggering_after_config_change_e2e"
     "test_trace_function_sync_attribute_extractor_error_logged"
+
+    # gRPC cannot connect to a local server in the sandbox
+    "test_grpc_error_metadata"
+    "test_cli_against_sample_agent"
   ];
 
   meta = {
