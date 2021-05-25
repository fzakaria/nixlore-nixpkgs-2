From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find shared libraries (on master)
Date: Tue, 25 May 2021 16:21:27 +0000
Message-ID: <124368.c848020644@nixpkgs.nixlore.dev>
In-Reply-To: <124368@nixpkgs.nixlore.dev>
References: <124368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124368#issuecomment-848020644
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had the same problem as this issue, was able to fix it with this patch (based on @leo60228's patch and @yokodake's info)

```patch
diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
index 841c979e..ae806c4a 100644
--- a/pkgs/applications/networking/instant-messengers/discord/base.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/base.nix
@@ -31,6 +31,7 @@ in stdenv.mkDerivation rec {
   dontWrapGApps = true;

   libPath = lib.makeLibraryPath [
+    libdrm mesa
     libcxx systemd libpulseaudio
     stdenv.cc.cc alsaLib atk at-spi2-atk at-spi2-core cairo cups dbus expat fontconfig freetype
     gdk-pixbuf glib gtk3 libnotify libX11 libXcomposite libuuid
@@ -50,7 +51,7 @@ in stdenv.mkDerivation rec {
     wrapProgram $out/opt/${binaryName}/${binaryName} \
         "''${gappsWrapperArgs[@]}" \
         --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-        --prefix LD_LIBRARY_PATH : ${libPath}
+        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName}

     ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
     ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
```
