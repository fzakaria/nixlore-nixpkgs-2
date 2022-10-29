From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailspin: init at 0.1
Date: Sat, 29 Oct 2022 08:14:06 +0000
Message-ID: <198425.patch.2b34a5c5fc14@nixpkgs.nixlore.dev>
In-Reply-To: <198425@nixpkgs.nixlore.dev>
References: <198425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198425/commits/2b34a5c5fc145a3b64f8a77d22a11f318fb484e4
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tailspin/default.nix | 30 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/tailspin/default.nix

diff --git a/pkgs/tools/misc/tailspin/default.nix b/pkgs/tools/misc/tailspin/default.nix
new file mode 100644
index 000000000000..741f7bcf2c1b
--- /dev/null
+++ b/pkgs/tools/misc/tailspin/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "tailspin";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "bensadeh";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-ReWgbAmEGpNOv6QArNT+eWaty88tChhH1nhH0vZe2/E=";
+  };
+
+  vendorSha256 = "sha256-rZJO/TSGrYwrtIKQpKhZZqnXY6IHNyjS26vBDv/iQ34=";
+
+  CGO_ENABLED = 0;
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "A log file highlighter and a drop-in replacement for `tail -f`";
+    homepage = "https://github.com/bensadeh/tailspin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "spin";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01034566a665..d9e100896f38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24348,6 +24348,8 @@ with pkgs;
 
   tailscale = callPackage ../servers/tailscale { };
 
+  tailspin = callPackage ../tools/misc/tailspin { };
+
   thanos = callPackage ../servers/monitoring/thanos { };
 
   trafficserver = callPackage ../servers/http/trafficserver { };
