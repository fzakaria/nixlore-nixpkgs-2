From: "Max Ambaum" <137820334+max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nwg-look: init at v0.2.4
Date: Fri, 04 Aug 2023 17:59:19 +0000
Message-ID: <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
In-Reply-To: <247157@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157/commits/9bf511d4e37759195ccffdb709ec3059c0992600
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/applications/misc/nwg-look/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
index 50bfa5f123dd..21b5a7a83324 100644
--- a/pkgs/applications/misc/nwg-look/default.nix
+++ b/pkgs/applications/misc/nwg-look/default.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
   patches = [ ./fix-paths.patch ];
 
   postPatch = ''
-    sed -i 's|@out@|'"''${out}"'|g' main.go tools.go
+    substituteInPlace main.go tools.go --replace '@out@' $out
   '';
 
   ldflags = [ "-s" "-w" ];
