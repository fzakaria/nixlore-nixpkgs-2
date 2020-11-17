From: "meutraa" <paul@lost.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mm: add self as maintainer
Date: Tue, 17 Nov 2020 14:39:07 +0000
Message-ID: <104055.patch.d39e238ff437@nixpkgs.nixlore.dev>
In-Reply-To: <104055@nixpkgs.nixlore.dev>
References: <104055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104055/commits/d39e238ff437102bae0ab2e89116a34d20ae5a31
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/mm/default.nix             | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mm/default.nix b/pkgs/applications/networking/instant-messengers/mm/default.nix
index 681757743a08..a9306a751ac8 100644
--- a/pkgs/applications/networking/instant-messengers/mm/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mm/default.nix
@@ -12,9 +12,10 @@ buildGoModule {
 
   vendorSha256 = "sha256-zJJ9PzQShv2iRNyCg1XVscbwjV9ZtMIojJDtXXm3rVM=";
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A file system based matrix client";
     homepage = "https://git.lost.host/meutraa/mm";
-    license = stdenv.lib.licenses.isc;
+    license = licenses.isc;
+    maintainers = with maintainers; [ meutraa ];
   };
 }
