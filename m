From: "Jauchi" <tst@p1ng.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nitrocli: init at 0.4.1
Date: Fri, 19 Nov 2021 19:32:58 +0000
Message-ID: <146661.patch.14fcf53e0c60@nixpkgs.nixlore.dev>
In-Reply-To: <146661@nixpkgs.nixlore.dev>
References: <146661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146661/commits/14fcf53e0c60537fea6fd4f62782abb490735544
X-GitHub-Login: Jauchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++++
 pkgs/tools/security/nitrocli/default.nix | 41 ++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/security/nitrocli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bc9aaed9c80a..e68b7a7df6dc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5224,6 +5224,12 @@
     githubId = 3874017;
     name = "Jappie Klooster";
   };
+  jauchi = {
+    email = "tst@p1ng.link";
+    github = "Jauchi";
+    githubId = 17363382;
+    name = "Jauchi";
+  };
   javaguirre = {
     email = "contacto@javaguirre.net";
     github = "javaguirre";
diff --git a/pkgs/tools/security/nitrocli/default.nix b/pkgs/tools/security/nitrocli/default.nix
new file mode 100644
index 000000000000..6307cc784bcc
--- /dev/null
+++ b/pkgs/tools/security/nitrocli/default.nix
@@ -0,0 +1,41 @@
+{ pinentry, gnupg, libusb1, hidapi, lib, rustPlatform, fetchFromGitHub }:
+rustPlatform.buildRustPackage rec {
+  pname = "nitrocli";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "d-e-s-o";
+    repo = "nitrocli";
+    rev = "8a8250f262100a95164a7b0ff8e1ea7d5c17e3a6";
+    sha256 = "1lvl6z9xh479dzpdv11wnxdr9amm8np2037bg79i6im6y23jyn4g";
+  };
+
+  cargoSha256 = "0k58bckxxc7kjj3swsm5gg2pvxc7dn7k5s0bv1lajx9gxrhrb04n";
+
+  buildInputs = [
+    # These are needed to have an actually useful application, not strictly required, but you can't enter PINs without them...
+    gnupg
+    pinentry
+    # Absolute requirements
+    libusb1
+    hidapi
+  ];
+
+  # Do not compile all binaries, just nitrocli (shell-complete is useless to us)
+  cargoBuildFlags = [ "--bin=nitrocli" ];
+
+  # Tests could cause massive problems and will only work on a factory reset device (assuming one is even connected during testing stage).
+  # Disable all tests for now...
+  doCheck = false;
+
+  meta = {
+    description = "A command line tool for interacting with nitrokey devices";
+    longDescription = ''In order for this tool to work, you need to configure your gpg-agent to use your preferred pinentry program.'';
+    homepage = "https://github.com/d-e-s-o/nitrocli";
+    downloadPage = "https://github.com/d-e-s-o/nitrocli/releases";
+    changelog = "https://github.com/d-e-s-o/nitrocli/releases";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jauchi ];
+    platforms = [ lib.platforms.linux ];
+  };
+}
