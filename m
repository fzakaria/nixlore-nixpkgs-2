From: "tuxa" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] concord init at v2.2.0
Date: Mon, 10 Apr 2023 07:51:15 +0000
Message-ID: <225550.patch.d3399ccd564a@nixpkgs.nixlore.dev>
In-Reply-To: <225550@nixpkgs.nixlore.dev>
References: <225550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225550/commits/d3399ccd564a4fd88d177851c9bab706296295a3
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/concord/default.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/concord/default.nix

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
new file mode 100644
index 000000000000..1f0db45c68af
--- /dev/null
+++ b/pkgs/development/libraries/concord/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkgs }:
+
+stdenv.mkDerivation rec {
+  pname = "concord";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "cogmasters";
+    repo = "concord";
+    rev = "v${version}";
+    sha256 = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
+  };
+
+  buildInputs = [ pkgs.curl ];
+
+  makeFlags = [ "PREFIX=$(out)/local"];
+
+  meta = with lib; {
+    home = "https://cogmasters.github.io/concord/";
+    description = "A Discord API wrapper library made in C ";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mrtuxa ];
+    platforms = platforms.linux;
+  };
\ No newline at end of file
