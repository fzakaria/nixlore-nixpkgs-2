From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] home-assistant: disable test_periodic_task_entering_dst
Date: Fri, 18 Mar 2022 00:09:32 +0000
Message-ID: <164656.patch.658366ed17a4@nixpkgs.nixlore.dev>
In-Reply-To: <164656@nixpkgs.nixlore.dev>
References: <164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164656/commits/658366ed17a471bda3f0e85e23bf854241b709bf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 695febd118c7..2809a6bac6ab 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -882,6 +882,8 @@ in with py.pkgs; buildPythonApplication rec {
     # august/test_lock.py: AssertionError: assert 'unlocked' == 'locked' / assert 'off' == 'on'
     "test_lock_update_via_pubnub"
     "test_door_sense_update_via_pubnub"
+    # tests/helpers/test_event.py: flaky date/time issue
+    "test_periodic_task_entering_dst"
   ];
 
   preCheck = ''
