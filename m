From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mautrix-facebook: Add version test.
Date: Sat, 08 Jan 2022 23:33:09 +0000
Message-ID: <154067.patch.16e552207519@nixpkgs.nixlore.dev>
In-Reply-To: <154067@nixpkgs.nixlore.dev>
References: <154067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154067/commits/16e552207519f0d8015ef5bd2c2fae685eb0a53e
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-facebook/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
index e1c4c548314e..33df669aaac5 100644
--- a/pkgs/servers/mautrix-facebook/default.nix
+++ b/pkgs/servers/mautrix-facebook/default.nix
@@ -38,8 +38,6 @@ python3.pkgs.buildPythonPackage rec {
     sed -i -e 's/,<.*//' requirements.txt
   '';
 
-  doCheck = false;
-
   postInstall = ''
     mkdir -p $out/bin
 
@@ -50,6 +48,10 @@ python3.pkgs.buildPythonPackage rec {
     chmod +x $out/bin/mautrix-facebook
   '';
 
+  checkPhase = ''
+    $out/bin/mautrix-facebook --help
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/mautrix/facebook";
     description = "A Matrix-Facebook Messenger puppeting bridge";
