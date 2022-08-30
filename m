From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Tue, 30 Aug 2022 18:59:04 +0000
Message-ID: <188322.c1232046481@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1232046481
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're testing this on `aarch64-darwin` you can apply the following patch:
```patch
diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index f21eed3d516..9b0c56f4f5d 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -41,11 +41,13 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;

   postPatch = ''
-    # aarch64 code is compiled on all targets, which causes Apple SDK headers to error out.
-    # Since multilib doesnt work on darwin i dont know of a better way of handling this.
     substituteInPlace makefile \
+    ${if stdenv.isx86_64 then ''
       --replace "-arch arm64e" "" \
       --replace "-arch arm64" ""
+    '' else if stdenv.isAarch64 then ''
+      --replace "-arch x86_64" ""
+    '' else throw "unsupported platform"}

     # `NSScreen::safeAreaInsets` is only available on macOS 12.0 and above, which frameworks arent packaged.
     # When a lower OS version is detected upstream just returns 0, so we can hardcode that at compiletime.
@@ -117,7 +119,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     platforms = platforms.darwin;
     # Fails to find `<Foundation/Foundation.h>` when cross compiling from x86_64-darwin, even with `CoreFoundation` added in `buildInputs`.
-    broken = hostPlatform.isAarch64;
+    #broken = hostPlatform.isAarch64;
     maintainers = with maintainers; [
       cmacrae
       shardy
```
Another user in an [upstream discussion thread](https://github.com/koekeishiya/yabai/discussions/1244#discussioncomment-3506974) reported compiling for `aarch64-darwin` doesn't work out of the box, based on [this discourse thread](https://discourse.nixos.org/t/error-unknown-target-cpu-armv8-3-a/16833) I think the patch might help.

I'll apply the patch in this PR if its reported that it fixes the problem, otherwise we can switch to the binary release until someone provides a working fix.
