From: "mlvzk" <mlvzk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csview: init at 0.3.1
Date: Thu, 17 Sep 2020 20:48:10 +0000
Message-ID: <98180.patch.1848472cfa85@nixpkgs.nixlore.dev>
In-Reply-To: <98180@nixpkgs.nixlore.dev>
References: <98180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98180/commits/1848472cfa8587d8f7ae24c8cb9e332d65d2813b
X-GitHub-Login: mlvzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/csview/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/text/csview/default.nix

diff --git a/pkgs/tools/text/csview/default.nix b/pkgs/tools/text/csview/default.nix
new file mode 100644
index 000000000000..375b1f6c3d4a
--- /dev/null
+++ b/pkgs/tools/text/csview/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "csview";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "wfxr";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1956vjs210i9xli6dzr6afbz4z4c76m5iplrisznshky1ac19yk6";
+  };
+
+  cargoSha256 = "0w3rs56jbqx4b38fj5wkshkx626zii515mklwyy10cfwm6icnklf";
+
+  meta = with stdenv.lib; {
+    description = "A high performance csv viewer with cjk/emoji support";
+    homepage = "https://github.com/wfxr/csview";
+    license = with licenses; [ mit asl20 ];
+    maintainers = [ maintainers.mlvzk ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35bfbcbdc736..8eb1fc75c585 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1715,6 +1715,8 @@ in
 
   csv2odf = callPackage ../applications/office/csv2odf { };
 
+  csview = callPackage ../tools/text/csview { };
+
   csvkit = callPackage ../tools/text/csvkit { };
 
   csv2latex = callPackage ../tools/misc/csv2latex { };
