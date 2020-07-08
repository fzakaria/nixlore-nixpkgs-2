From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 11:02:05 +0000
Message-ID: <92657.rc451458718@nixpkgs.nixlore.dev>
In-Reply-To: <92657.rc451358134@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.rc451358134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451458718
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Command line tool for the Texas Instruments CC Debugger";
> +    longDescription = ''
> +      cc-tool provides support for Texas Instruments CC Debugger
> +    '';
> +    homepage = "https://github.com/dashesy/cc-tool";
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux;

It compiles fine on macOS :+1: . This looks almost good to go. My only worry is that the udev rules make the device world-writable, which is not nice from a security perspective. I am not sure how serious a threat this is, but I guess it could be used by another account to reflash a device? One option would be to do something like the following change, which only makes the device only accessible to root and members of `plugdev`:

```diff
diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
index fa9f7b10c09..6be0ab2acb5 100644
--- a/pkgs/development/tools/misc/cc-tool/default.nix
+++ b/pkgs/development/tools/misc/cc-tool/default.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ boost libusb1 ];
 
+  postPatch = ''
+    substituteInPlace udev/90-cc-debugger.rules \
+      --replace 'MODE="0666"' 'MODE="0660", GROUP="plugdev", TAG+="uaccess"'
+  '';
+
   postInstall = ''
     install -D udev/90-cc-debugger.rules $out/lib/udev/rules.d/90-cc-debugger.rules
   '';
```

Any opinions? (I couldn't test the above, since I don't have such a device.)
