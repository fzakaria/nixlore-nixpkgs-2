From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Thu, 07 Sep 2023 10:48:24 +0000
Message-ID: <253561.c1709932579@nixpkgs.nixlore.dev>
In-Reply-To: <253561@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#issuecomment-1709932579
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it worked for me with a `postInstall`. I've got also a small nitpick in here:

```
diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
index 66000d7..ca56219 100644
--- a/pkgs/development/misc/juce/default.nix
+++ b/pkgs/development/misc/juce/default.nix
@@ -27,7 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-r+Wf/skPDexm3rsrVBoWrygKvV9HGlCQd7r0iHr9avM=";
   };

-  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];

   buildInputs = [
     freetype # libfreetype.so
@@ -39,6 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     pcre # libpcre2.pc
   ];

+  postInstall = ''
+    mv $out/bin/JUCE-${finalAttrs.version}/* $out/bin
+    rmdir $out/bin/JUCE-${finalAttrs.version}
+    rm -r $out/include
+    rm -r $out/lib
+  '';
+
   meta = with lib; {
     description = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
     homepage = "https://github.com/juce-framework/JUCE";
```
