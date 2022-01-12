From: "Andreas Fehn" <fehnomenal@fehn.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvish: fix building unusable executable
Date: Wed, 12 Jan 2022 00:15:45 +0000
Message-ID: <154684.patch.3cf962f3ff79@nixpkgs.nixlore.dev>
In-Reply-To: <154684@nixpkgs.nixlore.dev>
References: <154684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154684/commits/3cf962f3ff7933fa3da532c382be637e7e08ffd9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two executables with conflicting names were build where the latter one
will not start the interactive shell.

(cherry picked from commit 54e83f150d305208a2088e71fa31132cd1186ec2)
---
 pkgs/shells/elvish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index 4a95f1627f43..e94354d68045 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -4,7 +4,7 @@ buildGoModule rec {
   pname = "elvish";
   version = "0.17.0";
 
-  excludedPackages = [ "website" ];
+  subPackages = [ "cmd/elvish" ];
 
   ldflags = [ "-s" "-w" "-X github.com/elves/elvish/pkg/buildinfo.Version==${version}" "-X github.com/elves/elvish/pkg/buildinfo.Reproducible=true" ];
 
