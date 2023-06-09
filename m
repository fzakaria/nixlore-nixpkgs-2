From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/go2rtc: add support for v4l2 video sources
Date: Fri, 09 Jun 2023 21:55:08 +0000
Message-ID: <236932.patch.cfd3a15923fa@nixpkgs.nixlore.dev>
In-Reply-To: <236932@nixpkgs.nixlore.dev>
References: <236932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236932/commits/cfd3a15923fa6fff06c15d30923ebc3c10cd0460
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Capturing from /dev/video* requires being member of the video group.

(cherry picked from commit 0983c18e6aba9d09da393ec131dabc53cc9a1181)
---
 nixos/modules/services/video/go2rtc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index 45506d551f1c..1151d31b68e6 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -103,6 +103,10 @@ in
       serviceConfig = {
         DynamicUser = true;
         User = "go2rtc";
+        SupplementaryGroups = [
+          # for v4l2 devices
+          "video"
+        ];
         StateDirectory = "go2rtc";
         ExecStart = "${cfg.package}/bin/go2rtc -config ${configFile}";
       };
