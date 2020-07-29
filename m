From: "Jan van den Berg" <git@koozz.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mgit: Init at 0.1.10
Date: Wed, 29 Jul 2020 13:29:57 +0000
Message-ID: <94173.patch.4f8dc9d948df@nixpkgs.nixlore.dev>
In-Reply-To: <94173@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173/commits/4f8dc9d948df9d872dd9d9bc59e384046ca23323
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/mgit/default.nix | 23 ++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/development/tools/misc/mgit/default.nix

diff --git a/pkgs/development/tools/misc/mgit/default.nix b/pkgs/development/tools/misc/mgit/default.nix
new file mode 100644
index 000000000000..203d0038f6f7
--- /dev/null
+++ b/pkgs/development/tools/misc/mgit/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mgit";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "koozz";
+    repo = pname;
+    rev = version;
+    sha256 = "0lsph259vwxrj8nprkz6dr2nahbl7h037zi6z8w8zgpcg0fs17y6";
+  };
+
+  cargoSha256 = "1a0sznzn1vmavs4l3wmpx3qjh98sknz3fjybsmicch25z3j75iyi";
+
+  meta = with stdenv.lib; {
+    description = "A utility that performs git actions on multiple directories within the current tree";
+    homepage = "https://github.com/koozz/mgit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ koozz ];
+    platforms = platforms.all;
+  };
+}
