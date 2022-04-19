From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wraith-master: init at 1.2.1
Date: Tue, 19 Apr 2022 20:31:18 +0000
Message-ID: <169361.patch.2c68b265909b@nixpkgs.nixlore.dev>
In-Reply-To: <169361@nixpkgs.nixlore.dev>
References: <169361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169361/commits/2c68b265909b748e329588bd6ff034f63987206c
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/wraith-master/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/wraith-master/default.nix

diff --git a/pkgs/applications/misc/wraith-master/default.nix b/pkgs/applications/misc/wraith-master/default.nix
new file mode 100644
index 000000000000..8530ab21d633
--- /dev/null
+++ b/pkgs/applications/misc/wraith-master/default.nix
@@ -0,0 +1,47 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, gtk3
+, libusb1
+, gradle
+, jdk
+, kotlin
+, scdoc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wraith-master";
+  version = "1.2.1";
+
+  src = fetchFromGitLab {
+    owner = "serebit";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-zuvNR9yTFqBPTN58jN63Iv0bkc6M6yZwTGOjWdnYaRk=";
+  };
+
+  nativeBuildInputs = [
+    scdoc
+    gradle
+  ];
+
+  buildInputs = [
+    gtk3
+    jdk
+    kotlin
+    libusb1
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace ./gradlew gradle
+  '';
+
+  meta = with lib; {
+    description = "A Wraith Prism RGB control application for Linux, built with GTK+ and Kotlin/Native";
+    homepage = "https://gitlab.com/serebit/wraith-master";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ papojari ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea60de4130e9..db647d4aff03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34628,6 +34628,8 @@ with pkgs;
 
   wraith = callPackage ../applications/networking/irc/wraith { };
 
+  wraith-master = callPackage ../applications/misc/wraith-master { };
+
   wxsqlite3 = callPackage ../development/libraries/wxsqlite3 {
     wxGTK = wxGTK30;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
