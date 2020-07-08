From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/networking/telepresence/default.nix
Date: Wed, 08 Jul 2020 19:33:14 +0000
Message-ID: <92743.patch.258bebd31de6@nixpkgs.nixlore.dev>
In-Reply-To: <92743@nixpkgs.nixlore.dev>
References: <92743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92743/commits/258bebd31de6e6322ed7a1abeb879f57323c2471
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/telepresence/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index e0118bf0bb82..285a3764e038 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -15,9 +15,7 @@ let
           sha256 = "1lp5b0h9v59igf8wybjn42w6ajw08blhiqmjwp4r7qnvmvmyaxhh";
         };
 
-        preBuild = ''
-          export SETUPTOOLS_SCM_PRETEND_VERSION="${sshuttleTelepresenceRev}"
-        '';
+        SETUPTOOLS_SCM_PRETEND_VERSION="${sshuttleTelepresenceRev}";
 
         postPatch = "rm sshuttle/tests/client/test_methods_nat.py";
         postInstall = "mv $out/bin/sshuttle $out/bin/sshuttle-telepresence";
