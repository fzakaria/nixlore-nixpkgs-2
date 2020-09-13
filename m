From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 13 Sep 2020 03:25:43 +0000
Message-ID: <95104.c691602376@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#issuecomment-691602376
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt I can do that. But I'm not seeing any version changes with ```git diff```. Do let me know if commit hashes ```2f55d6f697396e18f6ae644754013e47d9c647d2``` and ```2724f7be543ebc57a01f7fc4fa42efb0a13e24cc``` are the ones you intend for me to pull in.
```
-  pname = "btcpayserver";
+  name = "btcpayserver";
   version = "1.0.5.5";

   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = name;
+    repo = name;
     rev = "v${version}";
     sha256 = "11h1nrmb7f44msbhhiz9ddqh5ss2kz6d8ysnvd070x3xj5krgnxz";
   };
@@ -48,10 +48,10 @@ stdenv.mkDerivation rec {

   installPhase = ''
     cd ..
-    share=$out/share/$pname
+    share=$out/share/${name}
     mkdir -p $share
     mv -T source $share
-    install -D -m500 <(echo "$runScript" | sed "s|@@SHARE@@|$share|") $out/bin/$pname
+    install -D -m500 <(echo "$runScript" | sed "s|@@SHARE@@|$share|") $out/bin/${name}
   '';

   dontStrip = true;
diff --git a/pkgs/applications/blockchains/nbxplorer/default.nix b/pkgs/applications/blockchains/nbxplorer/default.nix
index 76ca21ef9aa..3c87de8d7b3 100644
--- a/pkgs/applications/blockchains/nbxplorer/default.nix
+++ b/pkgs/applications/blockchains/nbxplorer/default.nix
@@ -14,7 +14,7 @@ let
 in

 stdenv.mkDerivation rec {
-  pname = "nbxplorer";
+  name = "nbxplorer";
   version = "2.1.42";

   src = fetchFromGitHub {
@@ -35,11 +35,11 @@ stdenv.mkDerivation rec {
     nuget init ${linkFarmFromDrvs "deps" deps} $TMP/nuget

     dotnet restore --source $TMP/nuget NBXplorer/NBXplorer.csproj
-    dotnet publish --no-restore --output $out/share/$pname -c Release NBXplorer/NBXplorer.csproj
+    dotnet publish --no-restore --output $out/share/$name -c Release NBXplorer/NBXplorer.csproj
   '';

   installPhase = ''
-    makeWrapper $out/share/$pname/NBXplorer $out/bin/$pname \
+    makeWrapper $out/share/$name/NBXplorer $out/bin/$name \
```
