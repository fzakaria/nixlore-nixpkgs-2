From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemd-lock-handler: init at 2.4.1
Date: Tue, 25 Apr 2023 02:48:47 +0000
Message-ID: <228063.patch.df43ae51197c@nixpkgs.nixlore.dev>
In-Reply-To: <228063@nixpkgs.nixlore.dev>
References: <228063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228063/commits/df43ae51197c55ee77bd333fe95c1a77df020163
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/systemd-lock-handler/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd-lock-handler/default.nix

diff --git a/pkgs/os-specific/linux/systemd-lock-handler/default.nix b/pkgs/os-specific/linux/systemd-lock-handler/default.nix
new file mode 100644
index 000000000000..bcee79689bd3
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd-lock-handler/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+}:
+
+buildGoModule rec {
+  pname = "systemd-lock-handler";
+  version = "2.4.1";
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = "systemd-lock-handler";
+    rev = "v${version}";
+    hash = "sha256-dkOgdDGwinCvv+pO6wqykhG0J/cRtUb7uOSpIFDReoQ=";
+  };
+
+  vendorHash = "sha256-dWzojV3tDA5lLdpAQNC9NaADGyvV7dNOS3x8mfgNNtA=";
+
+  meta = with lib; {
+    description = "A systemd helper to handle lock events in systemd";
+    homepage = "https://git.sr.ht/~whynothugo/systemd-lock-handler";
+    license = licenses.isc;
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a709b6877de6..5ad981a984ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27382,6 +27382,8 @@ with pkgs;
 
   systemd-wait = callPackage ../os-specific/linux/systemd-wait { };
 
+  systemd-lock-handler = callPackage ../os-specific/linux/systemd-lock-handler { };
+
   sysvinit = callPackage ../os-specific/linux/sysvinit { };
 
   sysvtools = sysvinit.override {
