From: "Jens Nolte" <git@queezle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbonsai: init at 1.0.0
Date: Fri, 05 Mar 2021 04:54:21 +0000
Message-ID: <115161.patch.e550c99b732d@nixpkgs.nixlore.dev>
In-Reply-To: <115161@nixpkgs.nixlore.dev>
References: <115161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115161/commits/e550c99b732dcecdb25dae44b25c305f24133adf
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cbonsai/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/cbonsai/default.nix

diff --git a/pkgs/tools/misc/cbonsai/default.nix b/pkgs/tools/misc/cbonsai/default.nix
new file mode 100644
index 000000000000..50b0cfdfb09a
--- /dev/null
+++ b/pkgs/tools/misc/cbonsai/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitLab, pkg-config, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "cbonsai";
+  version = "1.0.0";
+
+  src = fetchFromGitLab {
+    owner = "jallbrit";
+    repo = "cbonsai";
+    rev = "v${version}";
+    sha256 = "sha256-RythVMwTvAdnDYYnnIHzjwiZkFK4S4j0k97eI4wkg8k=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ ncurses ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "cbonsai is a bonsai tree generator, written in C using ncurses.";
+    homepage = "https://gitlab.com/jallbrit/cbonsai";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ thelegy queezle ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e42ed1a0a005..eb1321efc5cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1154,6 +1154,8 @@ in
 
   inherit (nodePackages) castnow;
 
+  cbonsai = callPackage ../tools/misc/cbonsai { };
+
   certigo = callPackage ../tools/admin/certigo { };
 
   catcli = python3Packages.callPackage ../tools/filesystems/catcli { };
