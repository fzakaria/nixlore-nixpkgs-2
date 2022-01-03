From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rescrobbled: init at 0.4.0
Date: Mon, 03 Jan 2022 20:50:11 +0000
Message-ID: <153392.patch.bd33b3a467c2@nixpkgs.nixlore.dev>
In-Reply-To: <153392@nixpkgs.nixlore.dev>
References: <153392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153392/commits/bd33b3a467c23735741b059a815de75e64c61f58
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/rescrobbled/default.nix | 49 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/audio/rescrobbled/default.nix

diff --git a/pkgs/tools/audio/rescrobbled/default.nix b/pkgs/tools/audio/rescrobbled/default.nix
new file mode 100644
index 000000000000..3d024188e85e
--- /dev/null
+++ b/pkgs/tools/audio/rescrobbled/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, dbus
+, openssl
+, runtimeShell
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rescrobbled";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "InputUsername";
+    repo = "rescrobbled";
+    rev = "v${version}";
+    sha256 = "stz0mrXEFDGx+XLxMttb2XXR5n7cpw86USZQiUaagSw=";
+  };
+
+  cargoSha256 = "IxlhLIIHvEFBd+PghLsRq4PIxFwnHBJd0+79pxelzi4=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    openssl
+  ];
+
+  postPatch = ''
+    # Required for tests.
+    substituteInPlace src/filter.rs --replace '#!/usr/bin/bash' '#!${runtimeShell}'
+  '';
+
+  postInstall = ''
+    substituteInPlace rescrobbled.service --replace '%h/.cargo/bin/rescrobbled' "$out/bin/rescrobbled"
+    install -Dm644 rescrobbled.service -t "$out/share/systemd/user"
+  '';
+
+  meta = with lib; {
+    description = "MPRIS music scrobbler daemon";
+    homepage = "https://github.com/InputUsername/rescrobbled";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cba262f6b28a..e824b832386a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30842,6 +30842,8 @@ with pkgs;
 
   redeclipse = callPackage ../games/redeclipse { };
 
+  rescrobbled = callPackage ../tools/audio/rescrobbled { };
+
   rftg = callPackage ../games/rftg { };
 
   rigsofrods = callPackage ../games/rigsofrods {
