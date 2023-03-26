From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleep-on-lan: init at 1.1.1
Date: Sun, 26 Mar 2023 17:56:03 +0000
Message-ID: <223285.patch.430b8f07b5fa@nixpkgs.nixlore.dev>
In-Reply-To: <223285@nixpkgs.nixlore.dev>
References: <223285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223285/commits/430b8f07b5fa5681e47f96970e9b380ce6a34b17
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/networking/sleep-on-lan/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/networking/sleep-on-lan/default.nix

diff --git a/pkgs/tools/networking/sleep-on-lan/default.nix b/pkgs/tools/networking/sleep-on-lan/default.nix
new file mode 100644
index 000000000000..96a9b63e9129
--- /dev/null
+++ b/pkgs/tools/networking/sleep-on-lan/default.nix
@@ -0,0 +1,34 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "sleep-on-lan";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "SR-G";
+    repo = pname;
+    rev = "${version}-RELEASE";
+    sha256 = "sha256-WooFGIdXIIoJPMqmPpnT+bc+P+IARMSxa3CvXY9++mw=";
+  };
+
+  sourceRoot = "source/src";
+  vendorSha256 = "sha256-JqDDG53khtDdMLVOscwqi0oGviF+3DMkv5tkHvp1gJc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.BuildVersion=${version}"
+    "-X main.BuildVersionLabel=nixpkgs"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/SR-G/sleep-on-lan";
+    description = "Multi-platform process allowing to sleep on LAN a linux or windows computer, through wake-on-lan (reversed) magic packets or through HTTP REST requests.";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ devusb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489e3d50e00c..c58bb3ad3101 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30691,6 +30691,8 @@ with pkgs;
 
   slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
 
+  sleep-on-lan = callPackage ../tools/networking/sleep-on-lan { };
+
   slweb = callPackage ../applications/misc/slweb { };
 
   sonixd = callPackage ../applications/audio/sonixd { };
