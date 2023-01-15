From: "Gregor Kleen" <20089782+gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chrony: add gkleen as maintainer for nixos test for ptp_kvm
Date: Sun, 15 Jan 2023 18:04:56 +0000
Message-ID: <210959.patch.bc87fc0b2746@nixpkgs.nixlore.dev>
In-Reply-To: <210959@nixpkgs.nixlore.dev>
References: <210959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210959/commits/bc87fc0b27460f3b6067973e7740c743a8e5e110
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 nixos/tests/chrony-ptp.nix      | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3f534813908c..3862c9cadbc5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5220,6 +5220,12 @@
     githubId = 60962839;
     name = "Mazen Zahr";
   };
+  gkleen = {
+    name = "Gregor Kleen";
+    email = "xpnfr@bouncy.email";
+    github = "gkleen";
+    githubId = 20089782;
+  };
   gleber = {
     email = "gleber.p@gmail.com";
     github = "gleber";
diff --git a/nixos/tests/chrony-ptp.nix b/nixos/tests/chrony-ptp.nix
index c5904645fc4e..b2634a8cfc5c 100644
--- a/nixos/tests/chrony-ptp.nix
+++ b/nixos/tests/chrony-ptp.nix
@@ -2,6 +2,10 @@ import ./make-test-python.nix ({ lib, ... }:
 {
   name = "chrony-ptp";
 
+  meta = {
+    maintainers = with lib.maintainers; [ gkleen ];
+  };
+
   nodes = {
     qemuGuest = { lib, ... }: {
       boot.kernelModules = [ "ptp_kvm" ];
