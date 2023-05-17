From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] poetry2nix: fix eval
Date: Wed, 17 May 2023 15:42:57 +0000
Message-ID: <232451.patch.9075febb3a70@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/9075febb3a70c411c4636d85e62577ec130e466e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/poetry2nix/poetry2nix/overrides/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
index 186313240571..efe4f79479f7 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
@@ -2670,7 +2670,7 @@ lib.composeManyExtensions [
           python = self.python;
         }
       ).wheel.override {
-        inherit (self) buildPythonPackage bootstrapped-pip setuptools;
+        inherit (self) buildPythonPackage bootstrapped-pip;
       }).overrideAttrs (old: {
         inherit (super.wheel) pname name version src;
       });
