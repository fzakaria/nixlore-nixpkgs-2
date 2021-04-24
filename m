From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libutp: init at master
Date: Sat, 24 Apr 2021 10:39:37 +0000
Message-ID: <120512.patch.28c0517cc703@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/28c0517cc703a301e727e08810fb80aff98993ec
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libutp/default.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/libutp/default.nix

diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
new file mode 100644
index 000000000000..ee40ee720eab
--- /dev/null
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake}:
+
+stdenv.mkDerivation rec {
+  pname = "libutp";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "transmission";
+    repo = "${pname}";
+    rev = "fda9f4b3db97ccb243fcbed2ce280eb4135d705b";
+    sha256 = "0z94v27c4aki4giq7551g1gnycxvi2inm2rfjmzqkc34w0n9kyqa";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "uTorrent Transport Protocol library";
+    homepage = "https://github.com/bittorrent/libutp";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.onny ];
+  };
+}
+
