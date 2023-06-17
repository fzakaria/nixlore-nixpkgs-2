From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpExtensions.uv: init at 0.3.0
Date: Sat, 17 Jun 2023 21:19:41 +0000
Message-ID: <238329.patch.6b3d77b511c1@nixpkgs.nixlore.dev>
In-Reply-To: <238329@nixpkgs.nixlore.dev>
References: <238329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238329/commits/6b3d77b511c1dea8f7a1f129364b5a74d5b236d9
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/uv/default.nix | 23 ++++++++++++++++++++
 pkgs/top-level/php-packages.nix              |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/php-packages/uv/default.nix

diff --git a/pkgs/development/php-packages/uv/default.nix b/pkgs/development/php-packages/uv/default.nix
new file mode 100644
index 000000000000..83d4b8e3a076
--- /dev/null
+++ b/pkgs/development/php-packages/uv/default.nix
@@ -0,0 +1,23 @@
+{ buildPecl, lib, fetchFromGitHub, libuv }:
+
+buildPecl rec {
+  pname = "uv";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "amphp";
+    repo = "ext-uv";
+    rev = "v${version}";
+    sha256 = "sha256-RYb7rszHbdTLfBi66o9hVkFwX+7RlcxH5PAw5frjpFg=";
+  };
+
+  buildInputs = [ libuv ];
+
+  meta = with lib; {
+    description = "Interface to libuv for php";
+    license = licenses.php301;
+    homepage = "https://github.com/amphp/ext-uv";
+    maintainers = teams.php.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index c351b5a3f3d9..c796693168f2 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -294,6 +294,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     swoole = callPackage ../development/php-packages/swoole { };
 
+    uv = callPackage ../development/php-packages/uv { };
+
     xdebug = callPackage ../development/php-packages/xdebug { };
 
     yaml = callPackage ../development/php-packages/yaml { };
