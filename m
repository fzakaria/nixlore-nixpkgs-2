From: "tuxa" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] concord: init at v2.2.0
Date: Fri, 03 Feb 2023 10:30:03 +0000
Message-ID: <214347.patch.da87eb44b623@nixpkgs.nixlore.dev>
In-Reply-To: <214347@nixpkgs.nixlore.dev>
References: <214347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214347/commits/da87eb44b62301953bbf0dfd098c95b428d9b2e0
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/concord/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/concord/default.nix

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
new file mode 100644
index 000000000000..76dd0e792d29
--- /dev/null
+++ b/pkgs/development/libraries/concord/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub, curl }:
+
+stdenv.mkDerivation rec {
+  pname = "concord";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Cogmasters";
+    repo = "concord";
+    rev = "v${version}";
+    hash = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
+  };
+
+  buildInputs = [ curl ];
+
+  installFlags = [ "PREFIX=${"out"}" ];
+
+  meta = with lib; {
+    description = "A Discord API wrapper library made in C";
+    homepage = "https://github.com/Cogmasters/concord";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mrtuxa ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8afd5a0055a0..a321e2cbccce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39002,4 +39002,6 @@ with pkgs;
   resgate = callPackage ../servers/resgate { };
 
   oversteer = callPackage ../applications/misc/oversteer { };
+
+  concord = callPackage ../development/libraries/concord { };
 }
