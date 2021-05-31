From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fakecam-gui:init at v0.0 (sic) [WIP]
Date: Mon, 31 May 2021 21:31:15 +0000
Message-ID: <125128.patch.b69b9f942997@nixpkgs.nixlore.dev>
In-Reply-To: <125128@nixpkgs.nixlore.dev>
References: <125128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125128/commits/b69b9f9429972f192428ea04b2a59a198d8b5a2c
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/fakecam-gui/default.nix             | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/video/fakecam-gui/default.nix

diff --git a/pkgs/applications/video/fakecam-gui/default.nix b/pkgs/applications/video/fakecam-gui/default.nix
new file mode 100644
index 000000000000..6085c308120f
--- /dev/null
+++ b/pkgs/applications/video/fakecam-gui/default.nix
@@ -0,0 +1,26 @@
+#Copied from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=fakecam-gui
+{ buildGoModule, fetchFromGitHub, lib, wrapGAppsHook, gtk3, polkit, ffmpeg, pkg-config }:
+buildGoModule rec{
+  pname = "fakecam-gui";
+  version = "0.0"; #not a typo
+  src = fetchFromGitHub {
+    owner = "UQuark0";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "SY2/Lx2dFXgY+Nr1Pj8owz41HPVxSx3LmGE8Hi9eTsk=";
+  };
+  vendorSha256 = "stISOOuaXZGYKaTU7JBpVsk+EZjKFjvjik5Nr3q9nxw=";
+  GOFLAGS = "-buildmode=pie -trimpath -ldflags=-linkmode=external -mod=readonly -modcacherw -v";
+  nativeBuildInputs = [ wrapGAppsHook pkg-config ];
+  buildInputs = [ gtk3 polkit ffmpeg ];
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
index aa34036c29fa..844e0cb33ddd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -413,6 +413,8 @@ in
 
   fakecam-cli = callPackage ../applications/video/fakecam-cli { };
 
+  fakecam-gui = callPackage ../applications/video/fakecam-gui { };
+
   fetchutils = callPackage ../tools/misc/fetchutils { };
 
   fet-sh = callPackage ../tools/misc/fet-sh { };
