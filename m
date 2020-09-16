From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: not able to make calls
Date: Wed, 16 Sep 2020 20:35:48 +0000
Message-ID: <98082.c693650949@nixpkgs.nixlore.dev>
In-Reply-To: <98082@nixpkgs.nixlore.dev>
References: <98082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98082#issuecomment-693650949
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, there's a missing runtime dependency on `libpulse.so`! This is almost certainly the wrong way to fix things, but voice/video calls work with the patch below. Adding `libpulseaudio` to `nativeBuildInputs` and `runtimeDependencies` does not work (even if I run `autoPatchelf` on the `ringrtc` node module, which I figured was worth a try due to the `--no-recurse` workaround).

```diff
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/defa
ult.nix                                                                                                                                                     
index dc8fc81d35e..98d19adb725 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -4,7 +4,7 @@
 , libXext, libXfixes, libXrender, libXtst, libXScrnSaver, nss, nspr, alsaLib
 , cups, expat, libuuid, at-spi2-core, libappindicator-gtk3
 # Runtime dependencies:
-, systemd, libnotify, libdbusmenu
+, systemd, libnotify, libdbusmenu, libpulseaudio
 # Unfortunately this also overwrites the UI language (not just the spell
 # checking language!):
 , hunspellDicts, spellcheckerLanguage ? null # E.g. "de_DE"
@@ -114,6 +114,7 @@ in stdenv.mkDerivation rec {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ] }"
+      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libpulseaudio ] }"
       ${customLanguageWrapperArgs}
     )
```
