From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkbashisms: fix hammering warnings
Date: Sat, 17 Apr 2021 21:38:35 +0000
Message-ID: <119754.patch.785ba85deb67@nixpkgs.nixlore.dev>
In-Reply-To: <119754@nixpkgs.nixlore.dev>
References: <119754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119754/commits/785ba85deb67a79c432aad1e72c094eac3c64e74
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/checkbashisms/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/checkbashisms/default.nix b/pkgs/development/tools/misc/checkbashisms/default.nix
index cdc35caf690c..6222bb312bb0 100644
--- a/pkgs/development/tools/misc/checkbashisms/default.nix
+++ b/pkgs/development/tools/misc/checkbashisms/default.nix
@@ -12,19 +12,28 @@ stdenv.mkDerivation rec {
   buildInputs = [ perl ];
 
   buildPhase = ''
+    runHook preBuild
+
     substituteInPlace ./scripts/checkbashisms.pl \
       --replace '###VERSION###' "$version"
+
+    runHook postBuild
   '';
   installPhase = ''
+    runHook preInstall
+
     installManPage scripts/$pname.1
     installShellCompletion --bash --name $pname scripts/$pname.bash_completion
     install -D -m755 scripts/$pname.pl $out/bin/$pname
+
+    runHook postInstall
   '';
 
   meta = {
     homepage = "https://sourceforge.net/projects/checkbaskisms/";
     description = "Check shell scripts for non-portable syntax";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kaction ];
     platforms = lib.platforms.unix;
   };
 }
