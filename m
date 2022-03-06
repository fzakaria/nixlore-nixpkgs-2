From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mmsd-tng: init at version 1.9
Date: Sun, 06 Mar 2022 22:05:25 +0000
Message-ID: <163071.patch.2f443fe9074b@nixpkgs.nixlore.dev>
In-Reply-To: <163071@nixpkgs.nixlore.dev>
References: <163071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163071/commits/2f443fe9074bb11439677a91137b62883bae58c7
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mmsd-tng/default.nix | 53 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/networking/mmsd-tng/default.nix

diff --git a/pkgs/tools/networking/mmsd-tng/default.nix b/pkgs/tools/networking/mmsd-tng/default.nix
new file mode 100644
index 000000000000..40a9a690fbc5
--- /dev/null
+++ b/pkgs/tools/networking/mmsd-tng/default.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, pkg-config
+, ninja
+, dbus
+, glib
+, modemmanager
+, libsoup
+, c-ares
+, protobuf
+, libphonenumber
+, mobile-broadband-provider-info
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mmsd-tng";
+  version = "1.9";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "kop316";
+    repo = "mmsd";
+    rev = version;
+    sha256 = "1l2wy4fg4k9rh4wbsa0m9nzwckfabinqxwzr1bl0478azd9wrb90";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    modemmanager
+    libsoup
+    c-ares
+    protobuf
+    libphonenumber
+    mobile-broadband-provider-info
+  ];
+
+  meta = with lib; {
+    description = "Transmits and receives MMMSes through ModemManager";
+    homepage = "https://gitlab.com/kop316/mmsd";
+    license = with licenses; [ gpl2Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ noneucat ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 111f3c81dad7..fd48e211b675 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27435,6 +27435,8 @@ with pkgs;
 
   mmsd = callPackage ../tools/networking/mmsd { };
 
+  mmsd-tng = callPackage ../tools/networking/mmsd-tng { };
+
   mmtc = callPackage ../applications/audio/mmtc { };
 
   mnamer = callPackage ../applications/misc/mnamer { };
