From: "Markus Kohlhase" <markus.kohlhase@slowtec.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microserver: init at 0.1.8
Date: Fri, 11 Sep 2020 09:43:42 +0000
Message-ID: <97748.patch.4ed3c35fd9c0@nixpkgs.nixlore.dev>
In-Reply-To: <97748@nixpkgs.nixlore.dev>
References: <97748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97748/commits/4ed3c35fd9c0a5290eab7c0f88b0123ea1b7cf2d
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/microserver/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/servers/microserver/default.nix

diff --git a/pkgs/servers/microserver/default.nix b/pkgs/servers/microserver/default.nix
new file mode 100644
index 000000000000..9132ef9672bd
--- /dev/null
+++ b/pkgs/servers/microserver/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+   pname = "microserver";
+   version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "robertohuertasm";
+    repo = "microserver";
+    rev = "v${version}";
+    sha256 = "1i9689ra5jnmhkxabrx4zcp5f422w9ql9m4xzldqwmpnckm736v6";
+  };
+
+  cargoSha256 = "1yn3xmmhpixiviayicl2szlzfjx5crffp3pq75d5nz6ky3miai9l";
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/robertohuertasm/microserver";
+    description = "Simple ad-hoc server with SPA support";
+    maintainers = with maintainers; [ flosse ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 246bcaa86889..95e25841e1b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5432,6 +5432,8 @@ in
 
   microcom = callPackage ../applications/misc/microcom { };
 
+  microserver = callPackage ../servers/microserver { };
+
   midisheetmusic = callPackage ../applications/audio/midisheetmusic { };
 
   mikutter = callPackage ../applications/networking/instant-messengers/mikutter { };
