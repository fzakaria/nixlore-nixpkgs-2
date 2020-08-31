From: "Jonas Grosse-Holz" <aber@der-b.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpdscheduler: init at 1.0.0
Date: Mon, 31 Aug 2020 14:24:59 +0000
Message-ID: <96838.patch.19da7dcc2f46@nixpkgs.nixlore.dev>
In-Reply-To: <96838@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838/commits/19da7dcc2f46961fb5ec713660583fd52e6771a4
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/mpdscheduler/default.nix            | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/audio/mpdscheduler/default.nix

diff --git a/pkgs/applications/audio/mpdscheduler/default.nix b/pkgs/applications/audio/mpdscheduler/default.nix
new file mode 100644
index 000000000000..a9f240c07956
--- /dev/null
+++ b/pkgs/applications/audio/mpdscheduler/default.nix
@@ -0,0 +1,27 @@
+{ fetchFromGitHub, stdenv, buildGoModule }:
+
+buildGoModule rec {
+  pname = "mpdscheduler";
+  version = "1.0.0";
+
+  rev = "v${version}";
+  name = "${pname}-${rev}";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "AberDerBart";
+    repo = "mpdscheduler";
+    sha256 = "1fxc416h1hisf3rdnk3h488hbapkmdpxhladbc0v6spgp6ck9y6s";
+  };
+
+  vendorSha256 = "19kxvgxx2cdgwpnqjkkfb0xw73hrf5h1486zfgyhpzm1r3rnwv0v";
+
+  goPackagePath = "github.com/AberDerBart/mpdscheduler";
+
+  meta = with stdenv.lib; {
+    description = "Adds alarm and sleep timer functionality to mpd";
+    maintainers = [ maintainers.aberDerBart ];
+    platforms = platforms.unix;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f2704a0fc67..d6021dbc6816 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21718,6 +21718,8 @@ in
 
   ympd = callPackage ../applications/audio/ympd { };
 
+  mpdscheduler = callPackage ../applications/audio/mpdscheduler { };
+
   nload = callPackage ../applications/networking/nload { };
 
   normalize = callPackage ../applications/audio/normalize { };
