From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] replace-secret: run installCheck
Date: Sun, 13 Dec 2026 11:09:06 +0000
Message-ID: <601802.patch.d1441e293634@nixpkgs.nixlore.dev>
In-Reply-To: <601802@nixpkgs.nixlore.dev>
References: <601802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601802/commits/d1441e293634a50406482afcaaed84a906812b44
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I7b1be4dc2e3f5843000fe31c714274ad6a6a6964
---
 pkgs/by-name/re/replace-secret/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/replace-secret/package.nix b/pkgs/by-name/re/replace-secret/package.nix
index f9e4b860f1c8..ce2e608dd02f 100644
--- a/pkgs/by-name/re/replace-secret/package.nix
+++ b/pkgs/by-name/re/replace-secret/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation {
     patchShebangs $out
     runHook postInstall
   '';
+
+  doInstallCheck = true;
+
   installCheckPhase = ''
     install -m 0600 ${./test/input_file} long_test
     $out/bin/replace-secret "replace this" ${./test/passwd} long_test
