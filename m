From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] wiretrustee: init at v0.1.0-beta.3
Date: Fri, 08 Oct 2021 21:47:52 +0000
Message-ID: <141032.patch.2af3923ff8c2@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/2af3923ff8c2d8a01517bc7833204f92113a7067
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/networking/wiretrustee/default.nix

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
new file mode 100644
index 000000000000..caecae5252f6
--- /dev/null
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "wiretrustee";
+  version = "0.1.0-beta.3";
+
+  src = fetchFromGitHub {
+    owner = "wiretrustee";
+    repo = "wiretrustee";
+    rev = "v${version}";
+    sha256 = "1i52zm660561mbhibwd3adgh8g4ql3m7hrgjndv23j2vn2vz12bp";
+  };
+
+  vendorSha256 = "014nkhy3kf2aq14k68h8fgcpvzn5bvd3jvsf26ix61nykc24laga";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Connect your devices into a single secure private WireGuard-based mesh network";
+    homepage = "https://github.com/wiretrustee/wiretrustee";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ _0x4A6F ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8b122cd9300..3e08ff457823 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10762,6 +10762,8 @@ with pkgs;
 
   wireguard-tools = callPackage ../tools/networking/wireguard-tools { };
 
+  wiretrustee = callPackage ../tools/networking/wiretrustee { };
+
   wg-friendly-peer-names = callPackage ../tools/networking/wg-friendly-peer-names { };
 
   woff2 = callPackage ../development/web/woff2 { };
