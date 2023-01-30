From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] added concord Package
Date: Mon, 30 Jan 2023 15:47:58 +0000
Message-ID: <213598.patch.98c5f438fea5@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598/commits/98c5f438fea5096f93fc0c9484d76b366fa00a32
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/concord/default.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/concord/default.nix

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
new file mode 100644
index 000000000000..bf68f3f80057
--- /dev/null
+++ b/pkgs/development/libraries/concord/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, curl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "concord";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Cogmasters";
+    repo = "concord";
+    rev = "v${version}";
+    hash = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8="; # Fill this in based on the fetch error
+  };
+
+  buildInputs = [
+    curl
+  ];
+
+  installFlags = [
+  	"PREFIX=${"out"}"
+  ];
+
+  meta = with lib; {
+    description = "A Discord API wrapper library made in C";
+    homepage = "https://github.com/Cogmasters/concord";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mrtuxa ];
+  };
+}
