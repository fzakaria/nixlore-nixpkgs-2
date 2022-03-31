From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] scalafix: enable installCheckPhase (doInstallCheck)
Date: Thu, 31 Mar 2022 23:20:47 +0000
Message-ID: <166730.patch.8ae30ec4cf82@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/8ae30ec4cf826309899f4871c2f47a2c4106f8eb
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalafix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
index a38b6cee8524..b140aaa9ce8b 100644
--- a/pkgs/development/tools/scalafix/default.nix
+++ b/pkgs/development/tools/scalafix/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation {
       --add-flags "-cp $CLASSPATH scalafix.cli.Cli"
   '';
 
+  doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/${baseName} --version | grep -q "${version}"
   '';
