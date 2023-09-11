From: "Abin Simon" <mail@meain.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corso: init at 0.12.0
Date: Mon, 11 Sep 2023 06:54:01 +0000
Message-ID: <254515.patch.39231fa2bf28@nixpkgs.nixlore.dev>
In-Reply-To: <254515@nixpkgs.nixlore.dev>
References: <254515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254515/commits/39231fa2bf287f5320389b61eb4619376222cf45
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corso/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/co/corso/package.nix

diff --git a/pkgs/by-name/co/corso/package.nix b/pkgs/by-name/co/corso/package.nix
new file mode 100644
index 000000000000..e3ad1f0fbb63
--- /dev/null
+++ b/pkgs/by-name/co/corso/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "corso";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "alcionai";
+    repo = "corso";
+    rev = "v${version}";
+    hash = "sha256-zNl2S3KzEOYPdOxNkyhxPSjEgOOo3paybX2wXs7wX5s=";
+  };
+
+  sourceRoot = "${src.name}/src";
+  subPackages = [ "." ];
+
+  vendorHash = "sha256-1JZ8TYlVttQzGW6vxYEokFZj8P9mUnik1Agmm19w+LI=";
+
+  ldflags = [ "-s" "-w" "-X 'github.com/alcionai/corso/src/internal/version.Version=${version}'" ];
+
+  postInstall = ''
+    mv $out/bin/{src,${pname}}
+  '';
+
+  meta = with lib; {
+    description = "Free, Secure, and Open-Source Backup for Microsoft 365";
+    homepage = "https://github.com/alcionai/corso";
+    changelog = "https://github.com/alcionai/corso/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ meain ];
+  };
+}
