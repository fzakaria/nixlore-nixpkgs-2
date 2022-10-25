From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/galene: set proper SystemCallFilter
Date: Tue, 25 Oct 2022 04:01:59 +0000
Message-ID: <197657.patch.19b481fbc634@nixpkgs.nixlore.dev>
In-Reply-To: <197657@nixpkgs.nixlore.dev>
References: <197657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197657/commits/19b481fbc634ffb81b449de4f38751ab9a031a3c
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/galene.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
index ded104792bc0..15ef09aa0b87 100644
--- a/nixos/modules/services/web-apps/galene.nix
+++ b/nixos/modules/services/web-apps/galene.nix
@@ -191,7 +191,7 @@ in
           RestrictRealtime = true;
           RestrictSUIDSGID = true;
           SystemCallArchitectures = "native";
-          SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
+          SystemCallFilter = [ "@system-service" "~@privileged" ];
           UMask = "0077";
         }
       ];
