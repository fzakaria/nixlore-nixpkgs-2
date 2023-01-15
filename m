From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] tvbrowser: add {pre,post}Install decoration hooks
Date: Sun, 15 Jan 2023 12:43:38 +0000
Message-ID: <210902.patch.17abe6d26a37@nixpkgs.nixlore.dev>
In-Reply-To: <210902@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902/commits/17abe6d26a37ee533158353e9db0940002f2fbcb
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tvbrowser/bin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/tvbrowser/bin.nix b/pkgs/applications/misc/tvbrowser/bin.nix
index 14c0b82dbce4..ec4920eabd05 100644
--- a/pkgs/applications/misc/tvbrowser/bin.nix
+++ b/pkgs/applications/misc/tvbrowser/bin.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/java/${pname}
     cp -R * $out/share/java/${pname}
     rm $out/share/java/${pname}/${pname}.{sh,desktop}
@@ -46,6 +48,8 @@ stdenv.mkDerivation rec {
     makeWrapper ${jre}/bin/java $out/bin/${pname} \
       --add-flags "--module-path=lib:${pname}.jar -m ${pname}/tvbrowser.TVBrowser"  \
       --chdir "$out/share/java/${pname}"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
