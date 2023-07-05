From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openweather-exporter: init at 0.0.11
Date: Wed, 05 Jul 2023 20:42:15 +0000
Message-ID: <241763.patch.c8c91dcd7983@nixpkgs.nixlore.dev>
In-Reply-To: <241763@nixpkgs.nixlore.dev>
References: <241763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241763/commits/c8c91dcd798331614ade8929682a7ef7fe0a85b7
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-openweather-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-openweather-exporter/package.nix b/pkgs/by-name/pr/prometheus-openweather-exporter/package.nix
new file mode 100644
index 000000000000..97def905b15d
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-openweather-exporter/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+}:
+
+buildGoModule rec {
+  version = "0.0.11";
+  pname = "prometheus-openweather-exporter";
+
+  src = fetchFromGitHub {
+    owner = "billykwooten";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-X7N4mvx/WuLS58bgEAyMejKtjoDTVf9XFvopZdon89o=";
+  };
+
+  vendorHash = "sha256-J8kUiedKxFPtvH95I0Op1WWnIh18diWFVDff8GgShCo=";
+
+  meta = {
+    description = "Prometheus exporter utilizing Openweather API to gather weather metrics.";
+    homepage = "https://github.com/billykwooten/openweather-exporter";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ icewind1991 ];
+  };
+}
