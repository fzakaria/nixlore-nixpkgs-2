From: "Fabian Hauser" <fabian@fh2.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/musescore: fix
Date: Wed, 30 Nov 2022 15:07:52 +0000
Message-ID: <203759.patch.7c602abc6b5c@nixpkgs.nixlore.dev>
In-Reply-To: <203759@nixpkgs.nixlore.dev>
References: <203759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203759/commits/7c602abc6b5c2c93e668e36328b7bb834c54db0e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7dd3214c52964a435d1fd3ccf902f214803a0a52)
---
 nixos/tests/musescore.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
index 18de0a550239..ac2f4ba74c0f 100644
--- a/nixos/tests/musescore.nix
+++ b/nixos/tests/musescore.nix
@@ -69,6 +69,10 @@ in
     # Wait until the export dialogue appears.
     machine.wait_for_window("Export")
     machine.screenshot("MuseScore1")
+    machine.send_key("shift-tab")
+    machine.sleep(1)
+    machine.send_key("shift-tab")
+    machine.sleep(1)
     machine.send_key("ret")
     machine.sleep(1)
     machine.send_key("ret")
