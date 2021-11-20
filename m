From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] asusctl: init at 4.3.0
Date: Sat, 20 Nov 2021 12:02:30 +0000
Message-ID: <146751.patch.c41767083f39@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751/commits/c41767083f39ba92e9c5a5c05fbd22cac49b5942
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/asusctl/default.nix | 41 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/linux/asusctl/default.nix

diff --git a/pkgs/os-specific/linux/asusctl/default.nix b/pkgs/os-specific/linux/asusctl/default.nix
new file mode 100644
index 000000000000..315a3d7fbb0f
--- /dev/null
+++ b/pkgs/os-specific/linux/asusctl/default.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitLab, rustPlatform
+, pkg-config
+, udev
+}:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  pname = "asusctl";
+  version = "4.3.0";
+
+  src = fetchFromGitLab {
+    owner = "asus-linux";
+    repo = "asusctl";
+    rev = version;
+    hash = "sha256-s0y5oK079Mwg9RTbSbcW1jGjhRH0X/GnSPI1e/G8m1c=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  cargoHash = "sha256-lKviCcwuJaLx+H9Qu6XXUFM3L99A4kgP1vR46hBhVRE=";
+
+  preInstall = ''
+    # Install the data.
+    # Let buildRustPackage handle installing build output in installPhase.
+    make install \
+      DESTDIR="$out" \
+      INSTALL_PROGRAM=true \
+      INSTALL_DATA="install -D -m 0444" \
+      prefix=""
+  '';
+
+  meta = with lib; {
+    description = "A control daemon, CLI tools, and a collection of crates for interacting with ASUS ROG laptops.";
+    homepage = https://gitlab.com/asus-linux/asusctl;
+    license = with licenses; [ mpl20 ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ bobvanderlinden  ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a19c44b88d63..14878f4a7eb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4687,6 +4687,8 @@ with pkgs;
 
   asunder = callPackage ../applications/audio/asunder { };
 
+  asusctl = callPackage ../os-specific/linux/asusctl { };
+
   autossh = callPackage ../tools/networking/autossh { };
 
   assh = callPackage ../tools/networking/assh { };
