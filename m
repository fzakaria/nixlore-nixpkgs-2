From: "clerie" <git@clerie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsnake: init at 3.0.1
Date: Mon, 19 Dec 2022 19:11:10 +0000
Message-ID: <206906.patch.cfde0671b9d7@nixpkgs.nixlore.dev>
In-Reply-To: <206906@nixpkgs.nixlore.dev>
References: <206906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206906/commits/cfde0671b9d7e52e4bd286f3e60f9d1bd8c696ca
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nsnake/default.nix   | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/games/nsnake/default.nix

diff --git a/pkgs/games/nsnake/default.nix b/pkgs/games/nsnake/default.nix
new file mode 100644
index 000000000000..aa3f568ec009
--- /dev/null
+++ b/pkgs/games/nsnake/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, lib, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "nsnake";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "alexdantas";
+    repo = "nSnake";
+    rev = "v${version}";
+    sha256 = "sha256-MixwIhyymruruV8G8PjmR9EoZBpaDVBCKBccSFL0lS8=";
+  };
+
+  buildInputs = [ ncurses ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "ncurses based snake game for the terminal";
+    homepage = "https://github.com/alexdantas/nSnake";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ clerie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8a6af28a25f..766fa716ce5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35302,6 +35302,8 @@ with pkgs;
 
   newtonwars = callPackage ../games/newtonwars { };
 
+  nsnake = callPackage ../games/nsnake { };
+
   nudoku = callPackage ../games/nudoku { };
 
   nxengine-evo = callPackage ../games/nxengine-evo { };
