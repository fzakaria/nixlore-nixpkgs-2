From: "Brian Li" <brnli7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanche-cli: init at 1.8.0
Date: Fri, 16 Jun 2023 13:41:08 +0000
Message-ID: <238096.patch.808adeb4d5a4@nixpkgs.nixlore.dev>
In-Reply-To: <238096@nixpkgs.nixlore.dev>
References: <238096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238096/commits/808adeb4d5a4d0fb869df62146bd62cf47cc2992
X-GitHub-Login: BriungRi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanche-cli/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/av/avalanche-cli/package.nix

diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
new file mode 100644
index 000000000000..cebd38e2985d
--- /dev/null
+++ b/pkgs/by-name/av/avalanche-cli/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "avalanche-cli";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ava-labs";
+    repo = "avalanche-cli";
+    tag = "v${version}";
+    hash = "sha256-3Ejj3dcYWhLca2HXaqgW6eP88YxsZOaWD3H8yDk8DEM=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-B0D2iZQ+ov+h5+a0oFAWcWdfoHk0pJAT5DOwd9BExt0=";
+
+  ldflags = [
+    "-X=github.com/ava-labs/avalanche-cli/cmd.Version=${version}"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Command line tool for Avalanche";
+    homepage = "https://github.com/ava-labs/avalanche-cli";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "avalanche-cli";
+  };
+}
