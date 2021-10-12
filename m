From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] writeShellApplication: run pre/postCheck hooks
Date: Tue, 12 Oct 2021 19:36:15 +0000
Message-ID: <141400.patch.d8ec0eeab7c6@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400/commits/d8ec0eeab7c631f9700d2fc66063f9fa06dbf693
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 3d5eb64bc821..beea1250b5f3 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -292,8 +292,10 @@ rec {
       '';
 
       checkPhase = if checkPhase == null then ''
+        runHook preCheck
         ${stdenv.shell} -n $out/bin/${name}
         ${shellcheck}/bin/shellcheck $out/bin/${name}
+        runHook postCheck
       ''
       else checkPhase;
     };
