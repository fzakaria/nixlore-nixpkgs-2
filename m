From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Use the preInstall hook to change the binary name
Date: Tue, 13 Sep 2022 19:31:07 +0000
Message-ID: <191106.patch.c69956cb788d@nixpkgs.nixlore.dev>
In-Reply-To: <191106@nixpkgs.nixlore.dev>
References: <191106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191106/commits/c69956cb788d10b62c5ab73582292e614ef39dbc
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/numary/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/numary/default.nix b/pkgs/tools/misc/numary/default.nix
index 90cb461d0e69..4f92df706ef9 100644
--- a/pkgs/tools/misc/numary/default.nix
+++ b/pkgs/tools/misc/numary/default.nix
@@ -21,6 +21,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-P4/wq2Sn6xEcIzYUFf6Vus1wrBBGKumTYFRoCEfkvrQ=";
 
+  tags = ["json1" "netgo"];
+
   ldflags = ["-X github.com/numary/ledger/cmd.Version=${version}"];
 
   # ldflags based on metadata from git and source
@@ -29,7 +31,9 @@ buildGoModule rec {
     ldflags+=" -X 'github.com/numary/ledger/cmd.BuildDate=$(cat DATE)'"
   '';
 
-  tags = ["json1" "netgo"];
+  preInstall = ''
+    mv $GOPATH/bin/ledger $GOPATH/bin/numary
+  '';
 
   # tests depend on docker runtime
   doCheck = false;
