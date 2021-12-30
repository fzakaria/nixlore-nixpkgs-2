From: "cherryblossom" <31467609+cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] elvish: properly set buildinfo via `ldflags`
Date: Thu, 30 Dec 2021 07:06:07 +0000
Message-ID: <152646.patch.5773043ac144@nixpkgs.nixlore.dev>
In-Reply-To: <152646@nixpkgs.nixlore.dev>
References: <152646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152646/commits/5773043ac1445a0e9904d6618d337b32891db210
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of [this commit][1] (v0.16.0), the module path of Elvish changed from
`github.com/elves/elvish` to `src.elv.sh`. This is also reflected in the
updated [packaging instructions][2].

This commit updates the `ldflags` in the derivation to use the new
module path so that `buildinfo.Reproducible` is correctly set to `true`.

[1]: https://github.com/elves/elvish/commit/196eea21d4f185d6ac203e7f9a4fa9a9c4d680f4
[2]: https://github.com/elves/elvish/blob/master/PACKAGING.md
---
 pkgs/shells/elvish/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index e94354d68045..66d14b9b9ff5 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, runCommand, elvish }:
 
 buildGoModule rec {
   pname = "elvish";
@@ -6,7 +6,7 @@ buildGoModule rec {
 
   subPackages = [ "cmd/elvish" ];
 
-  ldflags = [ "-s" "-w" "-X github.com/elves/elvish/pkg/buildinfo.Version==${version}" "-X github.com/elves/elvish/pkg/buildinfo.Reproducible=true" ];
+  ldflags = [ "-s" "-w" "-X src.elv.sh/pkg/buildinfo.Version==${version}" "-X src.elv.sh/pkg/buildinfo.Reproducible=true" ];
 
   src = fetchFromGitHub {
     owner = "elves";
@@ -33,5 +33,20 @@ buildGoModule rec {
 
   passthru = {
     shellPath = "/bin/elvish";
+    tests = runCommand "${pname}-buildinfo-test" {} ''
+      mkdir $out
+
+      ${elvish}/bin/elvish -c "
+        fn expect {|key expected|
+          var actual = \$buildinfo[\$key]
+          if (not-eq \$actual \$expected) {
+            fail '\$buildinfo['\$key']: expected '(to-string \$expected)', got '(to-string \$actual)
+          }
+        }
+
+        expect version ${version}
+        expect reproducible \$true
+      "
+    '';
   };
 }
