From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upterm: init at 0.4.6
Date: Sat, 31 Oct 2020 21:04:35 +0000
Message-ID: <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
In-Reply-To: <102276@nixpkgs.nixlore.dev>
References: <102276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102276/commits/c950692360faef6e24fc8f7c15aaffb47780a138
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/upterm/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/misc/upterm/default.nix

diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
new file mode 100644
index 000000000000..8eb737da54ac
--- /dev/null
+++ b/pkgs/tools/misc/upterm/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "upterm";
+  version = "0.4.6";
+
+  src = fetchFromGitHub {
+    owner = "owenthereal";
+    repo = "upterm";
+    rev = "v${version}";
+    sha256 = "1p7bwg8zlp45j5758wfbkpc95rpsa8xq0hn439bd2knrdsdadnnk";
+  };
+
+  doCheck = false;
+
+  vendorSha256 = null;
+
+  meta = with lib; {
+    description = "secure terminal-session sharing";
+    homepage = "https://upterm.dev";
+    license = licenses.asl20;
+    maintainers = [ maintainers.gilligan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17e3012ef1e9..c51d6196373d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7772,6 +7772,8 @@ in
 
   up = callPackage ../tools/misc/up { };
 
+  upterm = callPackage ../tools/misc/upterm { };
+
   upx = callPackage ../tools/compression/upx { };
 
   uq = callPackage ../misc/uq { };
