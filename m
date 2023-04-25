From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvswitch: 3.0.3 -> 3.1.1
Date: Tue, 25 Apr 2023 23:22:49 +0000
Message-ID: <228224.patch.080743310741@nixpkgs.nixlore.dev>
In-Reply-To: <228224@nixpkgs.nixlore.dev>
References: <228224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228224/commits/0807433107415671756c9547b802ffcec5d48a5b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openvswitch/default.nix | 4 ++--
 pkgs/os-specific/linux/openvswitch/generic.nix | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index 3fc597beaab3..664adfdc164c 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "3.0.3";
-  hash = "sha256-9QZlCnbx8s7737WD80NBIQLxcKvFXG/4dWd5Jrm9lGM=";
+  version = "3.1.1";
+  hash = "sha256-YEiRg6RNO5WlUiQHIhfF9tN6oRvhKnV2JRDO25Ok4gQ=";
 }
diff --git a/pkgs/os-specific/linux/openvswitch/generic.nix b/pkgs/os-specific/linux/openvswitch/generic.nix
index ff0238e51aba..be4bc90fe428 100644
--- a/pkgs/os-specific/linux/openvswitch/generic.nix
+++ b/pkgs/os-specific/linux/openvswitch/generic.nix
@@ -93,6 +93,9 @@ in stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
+  preCheck = ''
+    patchShebangs tests/
+  '';
 
   nativeCheckInputs = [
     iproute2
