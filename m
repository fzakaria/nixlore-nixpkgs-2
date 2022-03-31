From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] replace-secret: enable installCheckPhase (doInstallCheck)
Date: Thu, 31 Mar 2022 23:20:44 +0000
Message-ID: <166730.patch.9f8657145a02@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/9f8657145a028e2a4cb824caec09ce519eca3116
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/replace-secret/replace-secret.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/replace-secret/replace-secret.nix b/pkgs/build-support/replace-secret/replace-secret.nix
index 4881ba25f5d2..eba07c7fb225 100644
--- a/pkgs/build-support/replace-secret/replace-secret.nix
+++ b/pkgs/build-support/replace-secret/replace-secret.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation {
     patchShebangs $out
     runHook postInstall
   '';
+  doInstallCheck = true;
   installCheckPhase = ''
     install -m 0600 ${./test/input_file} long_test
     $out/bin/replace-secret "replace this" ${./test/passwd} long_test
