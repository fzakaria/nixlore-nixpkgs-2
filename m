From: "Deadbeef" <ent3rm4n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-notifyd: init at unstable-2023-07-24
Date: Mon, 24 Jul 2023 18:31:06 +0000
Message-ID: <245224.patch.e8a183b35159@nixpkgs.nixlore.dev>
In-Reply-To: <245224@nixpkgs.nixlore.dev>
References: <245224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245224/commits/e8a183b3515918baa380ddc43fce3e6486a118ca
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/wp-notifyd/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/audio/wp-notifyd/default.nix

diff --git a/pkgs/applications/audio/wp-notifyd/default.nix b/pkgs/applications/audio/wp-notifyd/default.nix
new file mode 100644
index 000000000000..0ace0226e302
--- /dev/null
+++ b/pkgs/applications/audio/wp-notifyd/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, fmt_9
+, libnotify
+, spdlog
+, wireplumber
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wp-notifyd";
+  version = "unstable-2023-07-24";
+
+  src = fetchFromGitHub {
+    owner = "LDAP";
+    repo = pname;
+    rev = "1d46728a43ca7d9f207b8309071ed8f22968e617";
+    hash = "sha256-UGz3AAFXpoEwxUk+SwD9zhVGWqpbJ6Prex1Gz9eTTDw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    fmt_9
+    libnotify
+    spdlog
+    wireplumber
+  ];
+
+  meta = with lib; {
+    description = "A notification daemon for Wireplumber";
+    homepage = "https://github.com/LDAP/wp-notifyd";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fee1-dead ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d39bcec81848..a9c3c9b6090e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14537,6 +14537,8 @@ with pkgs;
 
   wolf-shaper = callPackage ../applications/audio/wolf-shaper { };
 
+  wp-notifyd = callPackage ../applications/audio/wp-notifyd { };
+
   wpgtk = callPackage ../tools/X11/wpgtk { };
 
   wrap = callPackage ../tools/text/wrap { };
