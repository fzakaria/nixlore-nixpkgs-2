From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run `getcap` in steam-run (symbol lookup error: getcap: undefined symbol: cap_get_nsowner)
Date: Wed, 29 Jul 2020 18:50:31 +0000
Message-ID: <92795.c665839324@nixpkgs.nixlore.dev>
In-Reply-To: <92795@nixpkgs.nixlore.dev>
References: <92795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92795#issuecomment-665839324
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker error is caused by using nixpkgs getcap with libcap from steamrt.  Adding libcap to the steam FHS multiPkgs fixes this, but seems to break other things:

```diff
diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 56e1a09f36e..ea8cd3bc39c 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -111,6 +111,9 @@ in buildFHSUserEnv rec {
     libuuid
     libbsd
     alsaLib
+
+    # needed by getcap for vr startup
+    libcap
   ] ++ (if (!nativeOnly) then [
     (steamPackages.steam-runtime-wrapped.override {
       inherit runtimeOnly;
@@ -144,7 +147,6 @@ in buildFHSUserEnv rec {
     expat
     dbus
     cups
-    libcap
     SDL2
     libusb1
     dbus-glib
```

```
~/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher: error while loading shared libraries: libcap.so.2: cannot open shared object file: No such file or directory
```

This made me think about RPATH / LD_LIBRARY_PATH / RUNPATH and the implications of getcap using RUNPATH instead of RPATH.

Fixing getcap gets rid of the popup if you manually setcap, but that causes other issues you've already discovered.

I'm going to leave this for now.  I just wanted to document my investigation.
