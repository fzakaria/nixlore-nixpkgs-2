From: "Wesley Jr" <dev@wesleyjrz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lukesmithxyz-bible-grb: init at unstable-2022-06-01
Date: Sun, 08 Jan 2023 19:45:47 +0000
Message-ID: <209744.patch.e28c891e77f3@nixpkgs.nixlore.dev>
In-Reply-To: <209744@nixpkgs.nixlore.dev>
References: <209744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209744/commits/e28c891e77f308f27e91801610759292b897677b
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/lukesmithxyz-bible/grb.nix           | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/lukesmithxyz-bible/grb.nix

diff --git a/pkgs/applications/misc/lukesmithxyz-bible/grb.nix b/pkgs/applications/misc/lukesmithxyz-bible/grb.nix
new file mode 100644
index 000000000000..90427ed89204
--- /dev/null
+++ b/pkgs/applications/misc/lukesmithxyz-bible/grb.nix
@@ -0,0 +1,29 @@
+{ lib
+, gawk
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lukesmithxyz-bible-grb";
+  version = "unstable-2022-06-01";
+
+  src = fetchFromGitHub {
+    owner = "lukesmithxyz";
+    repo = "grb";
+    rev = "35a5353ab147b930c39e1ccd369791cc4c27f0df";
+    hash = "sha256-hQ21DXnkBJVCgGXQKDR+DjaDC3RXS2pNmSLDoHvHA4E=";
+  };
+
+  buildInputs = [ gawk ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Read the Word of God in Greek from your terminal.";
+    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
+    license = licenses.unlicense;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.wesleyjrz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b5fe5baf6fc..198535586df9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3322,6 +3322,8 @@ with pkgs;
 
   kjv = callPackage ../applications/misc/kjv { };
 
+  lukesmithxyz-bible-grb = callPackage ../applications/misc/lukesmithxyz-bible/grb.nix { };
+
   luigi = callPackage ../applications/networking/cluster/luigi { };
 
   m-cli = callPackage ../os-specific/darwin/m-cli { };
