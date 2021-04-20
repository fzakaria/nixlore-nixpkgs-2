From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] devhsell: pin nixpkgs version
Date: Tue, 20 Apr 2021 17:31:05 +0000
Message-ID: <119966.patch.b9bd4496673b@nixpkgs.nixlore.dev>
In-Reply-To: <119966@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966/commits/b9bd4496673bdbf612ad632a7c2d2b56764703ee
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be too costly for users to rebuild the devshell on every
change in nixpkgs. Also, an unpinned nixpkgs version might suddenly
become broken if nixpkgs changes in ways that devshell is not yet
compatible with.
---
 shell.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/shell.nix b/shell.nix
index 219445ea6c18..ae581b677a18 100644
--- a/shell.nix
+++ b/shell.nix
@@ -1,9 +1,14 @@
 { system ? builtins.currentSystem }:
 let
   # nixpkgs / devshell is only used for development. Don't add it to the flake.lock.
+  nixpkgsGitRev = "5268ee2ebacbc73875be42d71e60c2b5c1b5a1c7";
   devshellGitRev = "709fe4d04a9101c9d224ad83f73416dce71baf21";
 
-  nixpkgsSrc = ./.;
+  nixpkgsSrc = fetchTarball {
+    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsGitRev}.tar.gz";
+    sha256 = "080fvmg0i6z01h6adddfrjp1bbbjhhqk32ks6ch9gv689645ccfq";
+  };
+
 
   devshellSrc = fetchTarball {
     url = "https://github.com/numtide/devshell/archive/${devshellGitRev}.tar.gz";
