From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plag: init at unstable-2021-11-01
Date: Wed, 01 Dec 2021 23:19:55 +0000
Message-ID: <148216.patch.c460c18f8ab4@nixpkgs.nixlore.dev>
In-Reply-To: <148216@nixpkgs.nixlore.dev>
References: <148216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148216/commits/c460c18f8ab4f77f4d60e696e63f20b45116ea27
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/plag/default.nix | 29 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/networking/plag/default.nix

diff --git a/pkgs/tools/networking/plag/default.nix b/pkgs/tools/networking/plag/default.nix
new file mode 100644
index 000000000000..462369df0aa6
--- /dev/null
+++ b/pkgs/tools/networking/plag/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+}:
+
+stdenv.mkDerivation rec {
+  version = "unstable-2021-12-01";
+  pname = "plag";
+
+  src = fetchFromGitLab {
+    owner = "qratorlabs";
+    repo = "plag";
+    rev = "d860bc330ce039d1eb1e5e9fd257bd4a0f8ed48b";
+    sha256 = "06q2ydix48k3c8k3dqimg7r33g4aq3nyg46g6qajgvafgnfk1r39";
+  };
+
+  installPhase = ''
+    install -Dm755 plagmax "$out/bin/plagmax"
+    install -Dm755 plageq "$out/bin/plaggeq"
+  '';
+
+  meta = with lib; {
+    description = "Aggregate a list of IPv4 and IPv6 prefixes";
+    homepage = "https://gitlab.com/qratorlabs/plag/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ _0x4A6F ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 031e293860f2..d269c836c39e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8630,6 +8630,8 @@ with pkgs;
 
   pk2cmd = callPackage ../tools/misc/pk2cmd { };
 
+  plag = callPackage ../tools/networking/plag { };
+
   plantuml = callPackage ../tools/misc/plantuml { };
 
   plantuml-server = callPackage ../tools/misc/plantuml-server { };
