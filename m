From: "DomesticMoth" <silkmoth@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] meshnamed: init at 0.2.0
Date: Sun, 11 Dec 2022 18:06:12 +0000
Message-ID: <205657.patch.1fe094179b7c@nixpkgs.nixlore.dev>
In-Reply-To: <205657@nixpkgs.nixlore.dev>
References: <205657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205657/commits/1fe094179b7c093176ede8d411718461142d775e
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/meshnamed/default.nix | 26 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/networking/meshnamed/default.nix

diff --git a/pkgs/tools/networking/meshnamed/default.nix b/pkgs/tools/networking/meshnamed/default.nix
new file mode 100644
index 000000000000..a5b7f2c4b51e
--- /dev/null
+++ b/pkgs/tools/networking/meshnamed/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "meshnamed";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "zhoreeq";
+    repo = "meshname";
+    rev = "v${version}";
+    sha256 = "sha256-fmJOGjOFlHqxNaewtJg3jR+ol8p/zY6RBYeNsxLy6VE=";
+  };
+
+  vendorSha256 = "sha256-kiNxB2R3Z6Z/Resr3r4jKCImVhyoOY55dEiV+JRUjDk=";
+
+  subPackages = [ "cmd/meshnamed" ];
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Doomsday DNS";
+    homepage = "https://github.com/zhoreeq/meshname";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ DomesticMoth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8cd5ce1a4ea..1f2bee46a52e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9470,6 +9470,8 @@ with pkgs;
 
   mencal = callPackage ../applications/misc/mencal { } ;
 
+  meshnamed = callPackage ../tools/networking/meshnamed { };
+
   metamorphose2 = callPackage ../applications/misc/metamorphose2 { };
 
   metar = callPackage ../applications/misc/metar { };
