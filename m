From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Thu, 25 Mar 2021 22:36:16 +0000
Message-ID: <96633.c807636784@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-807636784
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first tried updating to `15.16.8` with the `.deb` but that didn't help.

> Use the _Other systems_ tar package instead of the deb, check if that makes `teamviewerd` run

I tried that, and that seems to work / bring us further. Using this diff:

```diff
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 1b564e8daf4..45572f9a6a8 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -6,25 +6,22 @@
 
 mkDerivation rec {
   pname = "teamviewer";
-  version = "15.15.5";
+  version = "15.16.8";
 
   src = fetchurl {
-    url = "https://dl.tvcdn.de/download/linux/version_15x/teamviewer_${version}_amd64.deb";
-    sha256 = "sha256-H/CSc2RcjI+Fm8awYcXm3ioAJpbSNEMwGVrTozMux3A=";
+    url = "https://dl.tvcdn.de/download/linux/version_15x/teamviewer_${version}_amd64.tar.xz";
+    sha256 = "sha256:08vlh2svk9vkln8gf7q0iv259iqzmi3mfa2v7d88h5gjchirkbi0";
   };
 
-  unpackPhase = ''
-    ar x $src
-    tar xf data.tar.*
-  '';
-
   nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];
   buildInputs = [ dbus qtbase qtwebkit qtx11extras libX11 ];
   propagatedBuildInputs = [ qtquickcontrols ];
 
   installPhase = ''
+    find . # TODO remove
+
     mkdir -p $out/share/teamviewer $out/bin $out/share/applications
-    cp -a opt/teamviewer/* $out/share/teamviewer
+    cp -a ./* $out/share/teamviewer
     rm -R \
       $out/share/teamviewer/logfiles \
       $out/share/teamviewer/config \
@@ -34,10 +31,12 @@ mkDerivation rec {
     ln -s $out/share/teamviewer/tv_bin/script/teamviewer $out/bin
     ln -s $out/share/teamviewer/tv_bin/teamviewerd $out/bin
     ln -s $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop $out/share/applications
-    ln -s /var/lib/teamviewer $out/share/teamviewer/config
-    ln -s /var/log/teamviewer $out/share/teamviewer/logfiles
+    ln -s /tmp/teamviewer $out/share/teamviewer/config
+    ln -s /tmp/teamviewer $out/share/teamviewer/logfiles
     ln -s ${xdg-utils}/bin $out/share/teamviewer/tv_bin/xdg-utils
 
+    ln -s /tmp/teamviewer.desktop $out/share/teamviewer/teamviewer.desktop
+
     for i in 16 20 24 32 48 256; do
       size=$i"x"$i
```

I now see

![image](https://user-images.githubusercontent.com/399535/112552010-5ab64a80-8dc2-11eb-962f-ede36d9e17b5.png)

> Ready to connect (secure connection)

and the process `/nix/store/8ndxfm93gy7vn99g3rwa0bxsasmzrbiz-teamviewer-15.16.8/share/teamviewer/tv_bin/teamviewerd -n -f` is shown in `ps aux`.

I am not using any service runnign as root here.

However, I cannot connect yet to my target machine; it gets stuck in

> Connecting...

![image](https://user-images.githubusercontent.com/399535/112552094-876a6200-8dc2-11eb-95ed-6ed3c2ead65a.png)

Maybe somnebody else could investigate further?
