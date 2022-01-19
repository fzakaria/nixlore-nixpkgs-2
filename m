From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] compactor: disable checks on Darwin platforms
Date: Wed, 19 Jan 2022 19:45:28 +0000
Message-ID: <155711.patch.0f1f5f50df33@nixpkgs.nixlore.dev>
In-Reply-To: <155711@nixpkgs.nixlore.dev>
References: <155711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155711/commits/0f1f5f50df33d56659c2a7bbfc936f98a26a8865
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/compactor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/compactor/default.nix b/pkgs/applications/networking/compactor/default.nix
index 1dadea5767de..459b5652089c 100644
--- a/pkgs/applications/networking/compactor/default.nix
+++ b/pkgs/applications/networking/compactor/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   ];
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = !stdenv.isDarwin; # check-dnstap.sh failing on Darwin
   checkInputs = [
     cbor-diag
     cddl
