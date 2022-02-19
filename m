From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] survex: disable check phase on Darwin
Date: Sat, 19 Feb 2022 13:57:38 +0000
Message-ID: <160899.patch.588d40e6492f@nixpkgs.nixlore.dev>
In-Reply-To: <160899@nixpkgs.nixlore.dev>
References: <160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160899/commits/588d40e6492f3743b1608210d5f62a3400b92924
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/survex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
index 109f76f9d046..17888cc8041f 100644
--- a/pkgs/applications/misc/survex/default.nix
+++ b/pkgs/applications/misc/survex/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   '';
 
   enableParallelBuilding = true;
-  doCheck = true;
+  doCheck = (!stdenv.isDarwin); # times out
   enableParallelChecking = false;
 
   meta = with lib; {
