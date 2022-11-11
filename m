From: "emmabastas" <emma.bastas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpw: don't run checkPhase on aarch64
Date: Fri, 11 Nov 2022 00:44:48 +0000
Message-ID: <200616.patch.2b94bf308556@nixpkgs.nixlore.dev>
In-Reply-To: <200616@nixpkgs.nixlore.dev>
References: <200616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200616/commits/2b94bf3085565522da6042913d0fe8b67fe2f0fa
X-GitHub-Login: emmabastas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mpw/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/mpw/default.nix b/pkgs/tools/security/mpw/default.nix
index 3973ed51343f..d91b92890a78 100644
--- a/pkgs/tools/security/mpw/default.nix
+++ b/pkgs/tools/security/mpw/default.nix
@@ -43,7 +43,9 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  doCheck = true;
+  # Some tests are expected to fail on ARM64
+  # See: https://gitlab.com/spectre.app/cli/-/issues/27#note_962950844 (mpw is a predecessor to spectre-cli and this issue is relevant to mpw as well)
+  doCheck = !(stdenv.isLinux && stdenv.isAarch64);
 
   checkPhase = ''
     runHook preCheck
