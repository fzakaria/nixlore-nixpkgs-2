From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/kanidm: auto-restart kanidm-unixd-tasks
Date: Sun, 11 Jun 2023 18:22:43 +0000
Message-ID: <237228.patch.808ffe7e6653@nixpkgs.nixlore.dev>
In-Reply-To: <237228@nixpkgs.nixlore.dev>
References: <237228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237228/commits/808ffe7e6653b4719822ce090e9ee844136bfbf6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 847a7f11029417a97df11618bca89ab0b0f4a464)
---
 nixos/modules/services/security/kanidm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 7ec7a1598735..71ccded7dce1 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -320,6 +320,7 @@ in
         ProtectHome = false;
         RestrictAddressFamilies = [ "AF_UNIX" ];
         TemporaryFileSystem = "/:ro";
+        Restart = "on-failure";
       };
       environment.RUST_LOG = "info";
     };
