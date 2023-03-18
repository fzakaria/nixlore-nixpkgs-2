From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 10:19:24 +0000
Message-ID: <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
In-Reply-To: <221814@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814/commits/250c4c441462047c325b79cbf7d6436353deaba3
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-wmbus/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/radio/rtl-wmbus/default.nix

diff --git a/pkgs/applications/radio/rtl-wmbus/default.nix b/pkgs/applications/radio/rtl-wmbus/default.nix
new file mode 100644
index 000000000000..4cf8944a003e
--- /dev/null
+++ b/pkgs/applications/radio/rtl-wmbus/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  version = "unstable-2022-05-07";
+  pname = "rtl-wmbus";
+
+  src = fetchFromGitHub {
+    owner = "xaelsouth";
+    repo = pname;
+    rev = "388e7adb8e87caba2fcd50de979a6473e66d475b";
+    sha256 = "sha256-PuKoF57wUKJDZu9EwpdRP34+MBPnhEp4VKOfEE/Kog0";
+  };
+
+  makeFlags = [
+    "COMMIT_HASH="
+    "TAG=${src.rev}"
+    "BRANCH="
+    "CHANGES="
+  ];
+
+  preBuild = ''
+    substituteInPlace Makefile \
+      --replace "CC=gcc" "CC?=gcc" \
+      --replace "/usr" ""
+  '';
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  meta = with lib; {
+    description = "Software defined receiver for Wireless M-Bus with RTL-SDR";
+    homepage = "https://github.com/xaelsouth/rtl-wmbus";
+    license = licenses.bsd2;
+    mainProgram = "rtl_wmbus";
+    maintainers = with maintainers; [ snicket2100 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41eb746d1752..4c84e480e6dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33137,6 +33137,8 @@ with pkgs;
 
   rtl-sdr = callPackage ../applications/radio/rtl-sdr { };
 
+  rtl-wmbus = callPackage ../applications/radio/rtl-wmbus { };
+
   rubyripper = callPackage ../applications/audio/rubyripper { };
 
   rucredstash = callPackage ../tools/security/rucredstash {
