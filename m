From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/manual: use lib.on
Date: Sun, 05 Mar 2023 20:46:42 +0000
Message-ID: <219742.patch.7ae6d9f29b63@nixpkgs.nixlore.dev>
In-Reply-To: <219742@nixpkgs.nixlore.dev>
References: <219742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219742/commits/7ae6d9f29b63bcbcc4d0bbab221d16faea3edb7e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 2e07edd61c2a..d626e1e776ce 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -56,9 +56,9 @@ let
         declarations =
           map
             (decl:
-              if hasPrefix (toString ../../..) (toString decl)
+              if lib.on hasPrefix toString ../../.. decl
               then
-                let subpath = removePrefix "/" (removePrefix (toString ../../..) (toString decl));
+                let subpath = removePrefix "/" (lib.on removePrefix toString ../../.. decl);
                 in { url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}"; name = subpath; }
               else decl)
             opt.declarations;
