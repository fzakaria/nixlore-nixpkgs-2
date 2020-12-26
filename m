From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: add passthru.tests
Date: Sat, 26 Dec 2020 02:51:33 +0000
Message-ID: <107607.patch.eeeb3dc7d0cc@nixpkgs.nixlore.dev>
In-Reply-To: <107607@nixpkgs.nixlore.dev>
References: <107607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107607/commits/eeeb3dc7d0ccecdeb88227ab9a8a98f7b85d75bf
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubernetes/default.nix             | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index d4ec9cf5ef30..637d310487e7 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -7,6 +7,7 @@
 , makeWrapper
 , rsync
 , installShellFiles
+, nixosTests
 
 , components ? [
     "cmd/kubelet"
@@ -81,6 +82,13 @@ stdenv.mkDerivation rec {
     find $out/bin $pause/bin -type f -exec remove-references-to -t ${go} '{}' +
   '';
 
+  passthru.tests = with nixosTests.kubernetes; {
+    dns-multinode = dns.multinode;
+    dns-singlenode = dns.singlenode;
+    rbac-multinode = rbac.multinode;
+    rbac-singlenode = rbac.singlenode;
+  };
+
   meta = with lib; {
     description = "Production-Grade Container Scheduling and Management";
     license = licenses.asl20;
