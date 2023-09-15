From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nuget: 6.3.1.1 -> 6.6.1.2
Date: Fri, 15 Sep 2023 23:32:38 +0000
Message-ID: <255386.patch.78dd0f11859a@nixpkgs.nixlore.dev>
In-Reply-To: <255386@nixpkgs.nixlore.dev>
References: <255386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255386/commits/78dd0f11859a0c0805838c4245ce57ed7b4ab4b7
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuget/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuget/package.nix b/pkgs/by-name/nu/nuget/package.nix
index 304b98039130..ff262c68ff64 100644
--- a/pkgs/by-name/nu/nuget/package.nix
+++ b/pkgs/by-name/nu/nuget/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (attrs: {
   pname = "Nuget";
-  version = "6.3.1.1";
+  version = "6.6.1.2";
 
   src = fetchFromGitHub {
     owner = "mono";
     repo = "linux-packaging-nuget";
     rev = "upstream/${attrs.version}.bin";
-    sha256 = "sha256-D7F4B23HK5ElY68PYKVDsyi8OF0DLqqUqQzj5CpMfkc=";
+    sha256 = "sha256-9/dSeVshHbpYIgGE/8OzrB4towrWVB3UxDi8Esmbu7Y=";
   };
 
   nativeBuildInputs = [
@@ -16,6 +16,8 @@ stdenv.mkDerivation (attrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/lib/${attrs.pname}
     cp -r . $out/lib/${attrs.pname}/
 
@@ -24,6 +26,8 @@ stdenv.mkDerivation (attrs: {
       "${mono}/bin/mono" \
       "$out/bin/nuget" \
       --add-flags "$out/lib/${attrs.pname}/nuget.exe"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
