From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Re-add `DynamicUser = true` per review discussion
Date: Tue, 07 Jun 2022 10:17:37 +0000
Message-ID: <176691.patch.b744fee88058@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/b744fee8805876a96c816aa1ec425160d63c3cab
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/github-runner/service.nix        | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index eb1f9caddae1..208ada4f31a3 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -238,7 +238,11 @@ with lib;
     # You may want to set this to `true` if not using coverage tooling on
     # compiled code
     LockPersonality = false;
+
+    # Note that this has some interactions with the User setting; so you may
+    # want to consult the systemd docs if using both.
+    DynamicUser = true;
   } // (
-    if cfg.user == null then { DynamicUser = true; } else { User = cfg.user; }
+    lib.optionalAttrs (cfg.user != null) { User = cfg.user; }
   ) // cfg.serviceOverrides;
 }
