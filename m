From: "Scott Reeves" <327943+Cottser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvish: 0.18.0 -> 0.19.2
Date: Tue, 21 Mar 2023 13:32:41 +0000
Message-ID: <222352.patch.5091b27a59f2@nixpkgs.nixlore.dev>
In-Reply-To: <222352@nixpkgs.nixlore.dev>
References: <222352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222352/commits/5091b27a59f2693ab1c89abeed8132bbd8758e12
X-GitHub-Login: star-szr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://elv.sh/blog/0.19.1-release-notes.html

Packaging has changed and what was previously called a 'reproducible'
build is now called 'official' and these builds are generated using a
docker image: https://github.com/elves/elvish/blob/master/PACKAGING.md
---
 pkgs/shells/elvish/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index f0c5611e3b3c..38ab7cb8dcce 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -2,20 +2,20 @@
 
 buildGoModule rec {
   pname = "elvish";
-  version = "0.18.0";
+  version = "0.19.2";
 
   subPackages = [ "cmd/elvish" ];
 
-  ldflags = [ "-s" "-w" "-X src.elv.sh/pkg/buildinfo.Version==${version}" "-X src.elv.sh/pkg/buildinfo.Reproducible=true" ];
+  ldflags = [ "-s" "-w" "-X src.elv.sh/pkg/buildinfo.Version==${version}" ];
 
   src = fetchFromGitHub {
     owner = "elves";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-AyTkJiNebpq17vdPluwJBztivezd+c1KAdWFTYYDIFE=";
+    sha256 = "sha256-eCPJXCgmMvrJ2yVqYgXHXJWb6Ec0sutc91LNs4yRBYk=";
   };
 
-  vendorSha256 = "sha256-iuklI7XEQUgZ2ObYRROxyiccZ1JkajK5OJA7hIcpRZQ=";
+  vendorSha256 = "sha256-VMI20IP1jVkUK3rJm35szaFDfZGEEingUEL/xfVJ1cc=";
 
   strictDeps = true;
   doCheck = false;
@@ -33,7 +33,6 @@ buildGoModule rec {
       }
 
       expect version ${version}
-      expect reproducible \$true
     "
 
     runHook postInstallCheck
