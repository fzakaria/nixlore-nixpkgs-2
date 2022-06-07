From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Fix user type
Date: Tue, 07 Jun 2022 10:17:38 +0000
Message-ID: <176691.patch.9a7f38040b43@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/9a7f38040b43a275f2606023ddef61c2a1ebe3de
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/options.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index daae32c9e81f..8cb1999a63f9 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -152,7 +152,7 @@ with lib;
   };
 
   user = mkOption {
-    type = types.str;
+    type = types.nullOr types.str;
     description = lib.mdDoc ''
       User under which to run the service. If null, will use a systemd dynamic user.
     '';
