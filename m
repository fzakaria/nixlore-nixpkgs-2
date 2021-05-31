From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fakecam-cli: init at 0.0 (sic)
Date: Mon, 31 May 2021 21:31:14 +0000
Message-ID: <125128.patch.33a50eb1f353@nixpkgs.nixlore.dev>
In-Reply-To: <125128@nixpkgs.nixlore.dev>
References: <125128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125128/commits/33a50eb1f353817477aa86dbec1abcd92f3749bd
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/fakecam-cli/default.nix             | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/video/fakecam-cli/default.nix

diff --git a/pkgs/applications/video/fakecam-cli/default.nix b/pkgs/applications/video/fakecam-cli/default.nix
new file mode 100644
index 000000000000..b45db09e389c
--- /dev/null
+++ b/pkgs/applications/video/fakecam-cli/default.nix
@@ -0,0 +1,24 @@
+#Copied from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=fakecam-cli
+{ buildGoModule, fetchFromGitHub, lib }:
+buildGoModule rec{
+  pname = "fakecam-cli";
+  version = "0.0"; #not a typo
+  src = fetchFromGitHub {
+    owner = "UQuark0";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "pBsjjomQEoqL8tXgh981A/fnlu/TYW/LrDBSzbxAm5Q=";
+  };
+  vendorSha256 = "ZQqvEsd2sRaAFo1lGVMJZ49CjQj4HLeLPbDCLY8yj8o=";
+  GOFLAGS = "-buildmode=pie -trimpath -ldflags=-linkmode=external -mod=readonly -modcacherw -v";
+  meta = with lib;{
+    description = ''
+      A fake webcam provider to stream custom video (CLI)
+      You need to add
+      boot.extraModprobeConfig = "options v4l2loopback exclusive_caps=1 video_nr=2";
+    '';
+    license = licenses.mit;
+    platform = platforms.linux;
+    maintainer = with maintainers;[];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85af183b8bcd..aa34036c29fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -411,6 +411,8 @@ in
 
   etBook = callPackage ../data/fonts/et-book { };
 
+  fakecam-cli = callPackage ../applications/video/fakecam-cli { };
+
   fetchutils = callPackage ../tools/misc/fetchutils { };
 
   fet-sh = callPackage ../tools/misc/fet-sh { };
