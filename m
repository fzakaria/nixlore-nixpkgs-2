From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/19]_don=E2=80=99t_rebuild_on_check?=
Date: Sun, 06 Nov 2022 13:11:39 +0000
Message-ID: <199851.patch.f13c3db166d3@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/f13c3db166d3306b115ea5e853568630b712c6bf
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-lite/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index 32a5070b9162..4da53a7a71b2 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -407,7 +407,6 @@ let root = rec {
         checkPhase = ''
           # Import current package from PWD
           export CL_SOURCE_REGISTRY="$PWD''${CL_SOURCE_REGISTRY:+:$CL_SOURCE_REGISTRY}"
-          ${callLisp lisp (asdfOpScript lispBuildOp pname lispSystems')}
           ${callLisp lisp (asdfOpScript "test-system" pname _lispOrigSystems)}
         '';
       } // localizedArgs // (a.optionalAttrs (length allDepsDerivs > 0) {
