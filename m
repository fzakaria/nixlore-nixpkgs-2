From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meek: init at 0.37.0
Date: Mon, 24 Jan 2022 18:33:17 +0000
Message-ID: <156576.patch.d87c1397d075@nixpkgs.nixlore.dev>
In-Reply-To: <156576@nixpkgs.nixlore.dev>
References: <156576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156576/commits/d87c1397d075d67efe88c808c6c98c3be43a09e9
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/meek/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/networking/meek/default.nix

diff --git a/pkgs/tools/networking/meek/default.nix b/pkgs/tools/networking/meek/default.nix
new file mode 100644
index 000000000000..79aefdcdceab
--- /dev/null
+++ b/pkgs/tools/networking/meek/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildGoModule, fetchgit }:
+
+buildGoModule rec {
+  pname = "meek";
+  version = "0.37.0";
+  src = fetchgit {
+    url = "https://git.torproject.org/pluggable-transports/meek.git";
+    rev = "v${version}";
+    hash = "sha256-bH7zrrHaVD7WplpEte1KfjzX0FMwp8MsHaOXe4Xlz3Q=";
+  };
+
+  vendorSha256 = "uFHqiYOKNVUXeNjVnVjjDQm2sLBh81Q2yWgQjusb9Ys=";
+
+  meta = with lib; {
+    maintainers = with maintainers; [ lourkeur ];
+    license = licenses.cc0;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb1f50663dbc..4580abc6d69f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1124,6 +1124,8 @@ with pkgs;
 
   lxterminal = callPackage ../applications/terminal-emulators/lxterminal { };
 
+  meek = callPackage ../tools/networking/meek { };
+
   microcom = callPackage ../applications/terminal-emulators/microcom { };
 
   mlterm = callPackage ../applications/terminal-emulators/mlterm {
