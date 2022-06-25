From: "CactiChameleon9" <51231053+CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pingu: init at 0.0.3
Date: Sat, 25 Jun 2022 09:06:42 +0000
Message-ID: <178963.patch.8be83b166332@nixpkgs.nixlore.dev>
In-Reply-To: <178963@nixpkgs.nixlore.dev>
References: <178963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178963/commits/8be83b166332bcbb9256ac5407145eb9a9bfe9eb
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pingu/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/networking/pingu/default.nix

diff --git a/pkgs/tools/networking/pingu/default.nix b/pkgs/tools/networking/pingu/default.nix
new file mode 100644
index 000000000000..87b20daf9795
--- /dev/null
+++ b/pkgs/tools/networking/pingu/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "pingu";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "sheepla";
+    repo = "pingu";
+    rev = "v${version}";
+    sha256 = "sha256-KYCG3L5x0ZdcyseffB0GoKpLZ/VG/qjMDh10qrLn62Y=";
+  };
+
+  vendorSha256 = "sha256-HkESF/aADGPixOeh+osFnjzhpz+/4NIsJOjpyyFF9Eg=";
+
+  meta = with lib; {
+    description = "Ping command implementation in Go but with colorful output and pingu ascii art";
+    homepage = "https://github.com/sheepla/pingu/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ CactiChameleon9 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da373b207d7a..f07eaf16c359 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9469,6 +9469,8 @@ with pkgs;
 
   pingtcp = callPackage ../tools/networking/pingtcp { };
 
+  pingu = callPackage ../tools/networking/pingu { };
+
   pinnwand = callPackage ../servers/pinnwand { };
 
   pinsel = callPackage ../tools/misc/pinsel { };
