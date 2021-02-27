From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minidlna: wait for external mount points
Date: Sat, 27 Feb 2021 19:13:03 +0000
Message-ID: <114585.patch.99a1b0b77628@nixpkgs.nixlore.dev>
In-Reply-To: <114585@nixpkgs.nixlore.dev>
References: <114585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114585/commits/99a1b0b776283ed52fe33d186551cd3196460c70
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/minidlna.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
index c580ba47dad3..22d994292938 100644
--- a/nixos/modules/services/networking/minidlna.nix
+++ b/nixos/modules/services/networking/minidlna.nix
@@ -176,7 +176,7 @@ in
       { description = "MiniDLNA Server";
 
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        after = [ "network.target" "local-fs.target" "remote-fs.target" ];
 
         serviceConfig =
           { User = "minidlna";
