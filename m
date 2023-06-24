From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault-bin: 1.12.5 -> 1.12.7
Date: Sat, 24 Jun 2023 11:37:53 +0000
Message-ID: <239571.patch.b0f23c55a49d@nixpkgs.nixlore.dev>
In-Reply-To: <239571@nixpkgs.nixlore.dev>
References: <239571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239571/commits/b0f23c55a49ddf5501cfc273e7002d7fb0ea62c6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-2121
Advisory: https://discuss.hashicorp.com/t/hcsec-2023-17-vault-s-kv-diff-viewer-allowed-html-injection/54814

Changelog:
https://github.com/hashicorp/vault/blob/v1.12.7/CHANGELOG.md
---
 pkgs/tools/security/vault/vault-bin.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
index 5b9b4a3ee432..daf1420271f5 100644
--- a/pkgs/tools/security/vault/vault-bin.nix
+++ b/pkgs/tools/security/vault/vault-bin.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "1.12.5";
+  version = "1.12.7";
 
   src =
     let
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       sha256 = selectSystem {
-        x86_64-linux = "sha256-L6sdDh+xEHm2JDo/lR668LtavHJuKE7qHukW2mhgAQ0=";
-        aarch64-linux = "sha256-YUlhdZHJuCcK5EgGjyUSB/P5u+9Ye71L+S8y3kocnb8=";
-        i686-linux = "sha256-JqYKzJRPacOYXAMwcfjSKk9NhS9sywn5Aqk+Z7wJUt8=";
-        x86_64-darwin = "sha256-asQInbCHj9FVqVBoqGzamLsl9izw/cerq56Farpiipk=";
-        aarch64-darwin = "sha256-TfbHj/6QP/NBbfn/1+Y4N36k4rrrcGzvmMc1WivlM/g=";
+        x86_64-linux = "sha256-sg7NNzNdUKuPv0L0pvPWEzFqlWUToT5MWcE7oE8ok7I=";
+        aarch64-linux = "sha256-fZniWZxMKth/uCOsg3MJvxMaROZiDa5SN2fhJUpDL9U=";
+        i686-linux = "sha256-NrNO1Dz8rbQz0eC+OWlU69wSgpzKcgf+Fx5zxpXyhb4=";
+        x86_64-darwin = "sha256-wQ4ehB8gWjzBBGUgOk80hQjSGh6smmYu6UGmnMpc3zI=";
+        aarch64-darwin = "sha256-I7Ij5yAO15OVmsJY+zsgdOlp9IxrsH6XqtQTagYDHXg=";
       };
     in
     fetchzip {
