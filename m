From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvi: misc improvement
Date: Fri, 05 May 2023 15:36:38 +0000
Message-ID: <230135.patch.de7a352fb2c4@nixpkgs.nixlore.dev>
In-Reply-To: <230135@nixpkgs.nixlore.dev>
References: <230135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230135/commits/de7a352fb2c4fd12e404ba4075f85d1e1c4bac9f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/openvi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/openvi/default.nix b/pkgs/applications/editors/openvi/default.nix
index 43c4d8927268..e104c4dd7591 100644
--- a/pkgs/applications/editors/openvi/default.nix
+++ b/pkgs/applications/editors/openvi/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PREFIX=$(out)"
-    # command -p will yield command not found erorr
+    # command -p will yield command not found error
     "PAWK=awk"
     # silently fail the chown command
     "IUSGR=$(USER)"
@@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     platforms = platforms.unix;
     maintainers = with maintainers; [ aleksana ];
+    mainProgram = "ovi";
   };
 }
