From: "klchen0112" <klchen0112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] plexamp: remove unnecessary call for removeAttrs
Date: Wed, 09 Aug 2023 06:06:13 +0000
Message-ID: <248091.patch.8f04c60280a7@nixpkgs.nixlore.dev>
In-Reply-To: <248091@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091/commits/8f04c60280a7ced96eb88ea746446a109c746582
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index 54530a72b90b..c1dd456d05c7 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -1,8 +1,7 @@
 { lib
 , stdenv
 , callPackage
-, ...
-} @args:
+}:
 
 let
   pname = "plexamp";
@@ -15,8 +14,6 @@ let
     maintainers = with maintainers; [ killercup synthetica ];
     platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
   };
-  extraArgs = removeAttrs args [ "callPackage" ];
-
 in
-if stdenv.isDarwin then callPackage ./darwin.nix (extraArgs // { inherit pname version meta; })
-else callPackage ./linux.nix (extraArgs // { inherit pname version meta; })
+if stdenv.isDarwin then callPackage ./darwin.nix { inherit pname version meta; }
+else callPackage ./linux.nix { inherit pname version meta; }
