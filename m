From: "Peter Hebden" <peterhebden6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gorched: init at 1.6
Date: Wed, 02 Aug 2023 01:46:07 +0000
Message-ID: <246683.patch.9ddbf0adfcf5@nixpkgs.nixlore.dev>
In-Reply-To: <246683@nixpkgs.nixlore.dev>
References: <246683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246683/commits/9ddbf0adfcf555ca39bd90c6eeee9dcf7ce57d7a
X-GitHub-Login: Piturnah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gorched/default.nix  | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/games/gorched/default.nix

diff --git a/pkgs/games/gorched/default.nix b/pkgs/games/gorched/default.nix
new file mode 100644
index 000000000000..2e24d24a21da
--- /dev/null
+++ b/pkgs/games/gorched/default.nix
@@ -0,0 +1,21 @@
+{ lib, stdenv, fetchFromGitHub, buildGoModule }:
+buildGoModule rec {
+  pname = "gorched";
+  version = "1.6";
+
+  src = fetchFromGitHub {
+    owner = "zladovan";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-cT6wkWUlz3ixv7Mu5143I5NxjfwhKQ6bLwrW3BwTtTQ=";
+  };
+
+  vendorHash = "sha256-9fucarQKltIxV8j8L+yQ6Fa7IRIhoQCNxcG21KYOpuw=";
+
+  meta = with lib; {
+    description = "Gorched is terminal based game written in Go inspired by \"The Mother of all games\" Scorched Earth";
+    homepage = "https://github.com/zladovan/gorched/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ piturnah ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71f9777d9ac0..645a6120fe14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36923,6 +36923,8 @@ with pkgs;
 
   eternity = callPackage ../games/doom-ports/eternity-engine { };
 
+  gorched = callPackage ../games/gorched { };
+
   gzdoom = callPackage ../games/doom-ports/gzdoom { };
 
   odamex = callPackage ../games/doom-ports/odamex { };
