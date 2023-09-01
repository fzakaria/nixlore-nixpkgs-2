From: "ayham" <me@ayham.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add hax11 package
Date: Fri, 01 Sep 2023 15:13:54 +0000
Message-ID: <252796.patch.19c87aa42c11@nixpkgs.nixlore.dev>
In-Reply-To: <252796@nixpkgs.nixlore.dev>
References: <252796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252796/commits/19c87aa42c113f465ef8b792a83bc4dab71432c4
X-GitHub-Login: ayham-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hax11/default.nix    | 41 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/games/hax11/default.nix

diff --git a/pkgs/games/hax11/default.nix b/pkgs/games/hax11/default.nix
new file mode 100644
index 0000000000000..db5c8e94e8b7b
--- /dev/null
+++ b/pkgs/games/hax11/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, multiStdenv
+, fetchFromGitHub
+, glibc
+, pkgs
+}:
+
+multiStdenv.mkDerivation {
+  pname = "hax11";
+
+  src = fetchFromGitHub {
+    owner = "ayham-1";
+    repo = "hax11";
+    rev = "fd2fc5c88ae45161ad67500d74cec018c02b9bc1";
+    sha256 = "1kc0rnips5640pqk6rxjvrd1ssgzgvivimck9ajl4kjm6yvc0l6m";
+  };
+
+  strictDeps = true;
+
+  buildInputs = with pkgs; [
+    gcc
+    glibc
+    xorg.gccmakedep
+    xorg.xorgproto
+    xorg.libXxf86vm
+    xorg.libX11
+    xorg.libXi
+    xorg.libXxf86vm
+  ];
+
+  outputs = [ "out" ];
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Hackbrary to Hook and Augment X11 protocol calls";
+    homepage = "https://github.com/ayham-1/hax11";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ ayham ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aecbd7eeb1ec0..4c039f33aa8c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5599,6 +5599,8 @@ with pkgs;
 
   has = callPackage ../applications/misc/has { };
 
+  hax11 = callPackage ../games/hax11 { };
+
   hdate = callPackage ../applications/misc/hdate { };
 
   headache = callPackage ../development/tools/headache { };
