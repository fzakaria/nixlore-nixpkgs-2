From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Tue, 25 Jul 2023 06:14:46 +0000
Message-ID: <244409.c1649188418@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1649188418
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing you can do which might help them, is to build `musescore` from nixpkgs' source with:

```diff
diff --git i/pkgs/applications/audio/musescore/default.nix w/pkgs/applications/audio/musescore/default.nix
index fa166051db6..da39772598d 100644
--- i/pkgs/applications/audio/musescore/default.nix
+++ w/pkgs/applications/audio/musescore/default.nix
@@ -80,6 +80,7 @@ in stdenv'.mkDerivation rec {
     # Don't bundle qt qml files, relevant really only for darwin, but we set
     # this for all platforms anyway.
     "-DMUE_COMPILE_INSTALL_QTQML_FILES=OFF"
+    "-DCMAKE_BUILD_TYPE=Debug"
   ];
 
   qtWrapperArgs = [
```

And then after it crashes, you'll be able to share with upstream the backtrace of of the crash, via `coredumpctl debug -1`. Then in that prompt, running `backtrace` will print all the backtrace of all functions from which the crash started.
