From: "Samuel Rivas" <samuelrivas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] readline: fix Setup.hs to work with Cabal 3
Date: Fri, 05 Feb 2021 06:56:22 +0000
Message-ID: <111985.patch.30eec30626bd@nixpkgs.nixlore.dev>
In-Reply-To: <111985@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985/commits/30eec30626bd7b8c592dab572e74443627d88a1c
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 pkgs/development/haskell-modules/hackage-packages.nix     | 2 --
 .../patches/readline-fix-for-cabal-3.patch                | 8 ++++++++
 3 files changed, 13 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3503dfdfb3ec..45d1e474efef 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1490,6 +1490,11 @@ self: super: {
   gi-gtk-hs = assert super.gi-gtk-hs.version == "0.3.8.1"; self.gi-gtk-hs_0_3_9;
   gi-xlib = assert super.gi-xlib.version == "2.0.8"; self.gi-xlib_2_0_9;
 
+  # Readline uses Distribution.Simple from Cabal 2, in a way that is not
+  # compatible with Cabal 3
+  readline = unmarkBroken (
+    appendPatch super.readline ./patches/readline-fix-for-cabal-3.patch);
+
   # INSERT NEW OVERRIDES ABOVE THIS LINE
 
 } // (let
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d5fa761bab6a..a1e1b6532381 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -211691,8 +211691,6 @@ self: {
        librarySystemDepends = [ ncurses readline ];
        description = "An interface to the GNU readline library";
        license = "GPL";
-       hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {inherit (pkgs) ncurses; inherit (pkgs) readline;};
 
   "readline-statevar" = callPackage
diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
new file mode 100644
index 000000000000..95853b32a14b
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
@@ -0,0 +1,8 @@
+--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100
++++ b/Setup.hs	2021-02-04 14:07:45.047443753 +0100
+@@ -3,4 +3,4 @@
+ import           Distribution.Simple
+ 
+ main :: IO ()
+-main = defaultMainWithHooks defaultUserHooks
++main = defaultMainWithHooks autoconfUserHooks
