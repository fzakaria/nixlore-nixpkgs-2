From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] FIXUP: audio_capture
Date: Fri, 07 Jan 2022 23:21:32 +0000
Message-ID: <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/3b6bd665857a8f42b3d47141c2384a008afa300a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 965100507cc2..1239569bdbc9 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -746,7 +746,7 @@ class Machine:
 
         def capture_info() -> Optional[Tuple[int, int]]:
             output = self.send_monitor_command("info capture")
-            lines = output.split("\r\n")
+            lines = output.splitlines()
             for line in lines:
                 match = info_capture_regex.match(line)
                 if match is None:
