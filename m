From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] em100: init at unstable-2023-06-12
Date: Mon, 12 Jun 2023 21:56:41 +0000
Message-ID: <237435.patch.d0ea4fb2f700@nixpkgs.nixlore.dev>
In-Reply-To: <237435@nixpkgs.nixlore.dev>
References: <237435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237435/commits/d0ea4fb2f700d5385bafbe98660a88fe7e16a8a0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/em100/default.nix | 46 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/misc/em100/default.nix

diff --git a/pkgs/tools/misc/em100/default.nix b/pkgs/tools/misc/em100/default.nix
new file mode 100644
index 000000000000..017f1d4e9f3b
--- /dev/null
+++ b/pkgs/tools/misc/em100/default.nix
@@ -0,0 +1,46 @@
+{ curl
+, fetchgit
+, lib
+, libusb1
+, pkg-config
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "em100";
+  version = "unstable-2023-06-12";
+
+  src = fetchgit {
+    url = "https://review.coreboot.org/em100";
+    rev = "a1d938f8b4253c76fb31e69de33266cb71bda141";
+    hash = "sha256-jkgdUKAQlg04fwVGw94JorwAKiJcgDbYtcQvAI2BepI=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    curl
+    libusb1
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    make em100
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 em100 $out/bin/em100
+    install -Dm644 60-dediprog-em100pro.rules $out/lib/udev/rules.d/dediprog_em100.rules
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.coreboot.org";
+    description = "Open source tool for the EM100 SPI flash emulator";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ felixsinger ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e26435ed865e..323166a67408 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7641,6 +7641,8 @@ with pkgs;
 
   flamerobin = callPackage ../applications/misc/flamerobin { };
 
+  em100 = callPackage ../tools/misc/em100 { };
+
   flashrom = callPackage ../tools/misc/flashrom { };
 
   flashrom-stable = callPackage ../tools/misc/flashrom-stable { };
