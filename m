From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notsodeep: init at 2019.5.29
Date: Sun, 20 Dec 2020 12:13:49 +0000
Message-ID: <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
In-Reply-To: <107254@nixpkgs.nixlore.dev>
References: <107254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107254/commits/b4e6563868ea8f73ef92d5e851e36e77a3e8489f
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding notsodeep which is an utility for active DPI circumvention.
the version number is last commit date of notsodeep repository.
---
 pkgs/tools/networking/notsodeep/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/networking/notsodeep/default.nix

diff --git a/pkgs/tools/networking/notsodeep/default.nix b/pkgs/tools/networking/notsodeep/default.nix
new file mode 100644
index 000000000000..7d9b001f4997
--- /dev/null
+++ b/pkgs/tools/networking/notsodeep/default.nix
@@ -0,0 +1,27 @@
+{ pkgs, stdenv, fetchFromGitHub }:
+with stdenv;
+mkDerivation {
+  # notsodeep doesn't have version number
+  # So I added last commit date instead
+  pname = "notsodeep";
+  version = "2019.5.29";
+  src = fetchFromGitHub {
+    owner = "farukuzun";
+    repo = "notsodeep";
+    rev = "470532243bff92fd8314f3693c4748604078b484";
+    sha256 = "0rzxszvjcv86516cv79zxs65jvd464483y6xv9g6l0bhjvrdr9kv";
+  };
+
+  buildInputs = with pkgs; [ libnetfilter_queue libnfnetlink ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp notsodeep $out/bin
+  '';
+  meta = with lib; {
+    description = "Active DPI circumvention utility for Linux";
+    homepage = "https://github.com/farukuzun/notsodeep";
+    license = licenses.asl20;
+    maintainers = [ maintainers.damhiya ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cdf4ec16500..5ff66a147d2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -699,6 +699,8 @@ in
 
   albert = libsForQt5.callPackage ../applications/misc/albert {};
 
+  notsodeep = callPackage ../tools/networking/notsodeep { };
+
   ### APPLICATIONS/TERMINAL-EMULATORS
 
   alacritty = callPackage ../applications/terminal-emulators/alacritty {
@@ -28966,4 +28968,5 @@ in
   lc3tools = callPackage ../development/tools/lc3tools {};
 
   zktree = callPackage ../applications/misc/zktree {};
+
 }
