From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jx: install completions
Date: Sun, 02 Aug 2020 04:01:00 +0000
Message-ID: <94512.patch.ca9f18df45cf@nixpkgs.nixlore.dev>
In-Reply-To: <94512@nixpkgs.nixlore.dev>
References: <94512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94512/commits/ca9f18df45cfcfafabf9d7b27a3de8ffb492e6e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/jx/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
index 5ae6ddf906f5..320c9c7d98ec 100644
--- a/pkgs/applications/networking/cluster/jx/default.nix
+++ b/pkgs/applications/networking/cluster/jx/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib }:
+{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
 
 buildGoModule rec {
   pname = "jx";
@@ -15,12 +15,21 @@ buildGoModule rec {
 
   subPackages = [ "cmd/jx" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildFlagsArray = ''
     -ldflags=
     -X github.com/jenkins-x/jx/pkg/version.Version=${version}
     -X github.com/jenkins-x/jx/pkg/version.Revision=${version}
   '';
 
+  postInstall = ''
+    for shell in bash zsh; do
+      $out/bin/jx completion $shell > jx.$shell
+      installShellCompletion jx.$shell
+    done
+  '';
+
   meta = with lib; {
     description = "JX is a command line tool for installing and using Jenkins X.";
     homepage = "https://jenkins-x.io";
