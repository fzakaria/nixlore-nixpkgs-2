From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] rshijack: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:36 +0000
Message-ID: <257958.patch.59aecced65db@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/59aecced65db75030aaab85c8677660a76469c19
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rshijack/package.nix       | 23 ++++++++++++++++++++++
 pkgs/tools/networking/rshijack/default.nix | 23 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/rs/rshijack/package.nix
 delete mode 100644 pkgs/tools/networking/rshijack/default.nix

diff --git a/pkgs/by-name/rs/rshijack/package.nix b/pkgs/by-name/rs/rshijack/package.nix
new file mode 100644
index 000000000000..150502572e64
--- /dev/null
+++ b/pkgs/by-name/rs/rshijack/package.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rshijack";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-ys1uiUQbge/eKAog2f0wL9xM+RxuxNlsc8ZceoDJk9s=";
+  };
+
+  cargoHash = "sha256-GkoRgl0jzej8HoD2wojLg71NQcGvQZTtdD4zuvsJa4Y=";
+
+  meta = with lib; {
+    description = "TCP connection hijacker";
+    homepage = "https://github.com/kpcyrd/rshijack";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ xrelkd ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/rshijack/default.nix b/pkgs/tools/networking/rshijack/default.nix
deleted file mode 100644
index 150502572e64..000000000000
--- a/pkgs/tools/networking/rshijack/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, fetchFromGitHub, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rshijack";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "kpcyrd";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-ys1uiUQbge/eKAog2f0wL9xM+RxuxNlsc8ZceoDJk9s=";
-  };
-
-  cargoHash = "sha256-GkoRgl0jzej8HoD2wojLg71NQcGvQZTtdD4zuvsJa4Y=";
-
-  meta = with lib; {
-    description = "TCP connection hijacker";
-    homepage = "https://github.com/kpcyrd/rshijack";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ xrelkd ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57b4afac16a9..5ce5ebe2a2a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12807,8 +12807,6 @@ with pkgs;
 
   rset = callPackage ../tools/admin/rset { };
 
-  rshijack = callPackage ../tools/networking/rshijack { };
-
   rshim-user-space = callPackage ../tools/misc/rshim-user-space { };
 
   rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
