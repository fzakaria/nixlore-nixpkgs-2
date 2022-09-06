From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gen6dns: init at 1.3
Date: Tue, 06 Sep 2022 20:27:31 +0000
Message-ID: <190054.patch.9c0908cb8292@nixpkgs.nixlore.dev>
In-Reply-To: <190054@nixpkgs.nixlore.dev>
References: <190054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190054/commits/9c0908cb829217edc38729eaf4bc603a39145a0f
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gen6dns/default.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/networking/gen6dns/default.nix

diff --git a/pkgs/tools/networking/gen6dns/default.nix b/pkgs/tools/networking/gen6dns/default.nix
new file mode 100644
index 000000000000..b69e2a299e6c
--- /dev/null
+++ b/pkgs/tools/networking/gen6dns/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "gen6dns";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://www.hznet.de/tools/gen6dns-${version}.tar.gz";
+    hash = "sha256-MhYfgzbGPmrhPx89EpObrEkxaII7uz4TbWXeEGF7Xws=";
+  };
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  makeFlags = [ "INSTALL_DIR=$(out)/bin" ];
+
+  meta = with lib; {
+    description = "Tool to generate static DNS records (AAAA and PTR) for hosts using Stateless Address Autoconfig (SLAAC)";
+    homepage = "https://www.hznet.de/tools.html#gen6dns";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ majiir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d2f6ac66b91..229e93896a47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1265,6 +1265,8 @@ with pkgs;
 
   gam = callPackage ../tools/admin/gam { };
 
+  gen6dns = callPackage ../tools/networking/gen6dns { };
+
   gfshare = callPackage ../tools/security/gfshare { };
 
   gh-cal = callPackage ../tools/misc/gh-cal {
