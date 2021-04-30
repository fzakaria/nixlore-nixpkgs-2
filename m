From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 30 Apr 2021 21:21:00 +0000
Message-ID: <95098.rc624216403@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473249784@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r624216403
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        glib
> +        gnome3.gtk
> +      ];
> +    in
> +    ''
> +      gappsWrapperArgs+=(
> +        --prefix MONO_PATH : "${gtk-sharp-3_0}/lib/mono/gtk-sharp-3.0"
> +        --prefix LD_LIBRARY_PATH : "${libPath}"

> Maybe try absolute paths in target?

I went down this path it seems to be a dead end.
```

libglib = gnome3.glib.out;

  patches = [
    (substituteAll {
      src = ./libraries.patch;
      inherit libglib;
    })
  ];
```
```

diff --git a/src/GnomeSubtitles/Execution/gnome-subtitles.exe.config b/src/GnomeSubtitles/Execution/gnome-subtitles.exe.config
index fa663ae..c596624 100644
--- a/src/GnomeSubtitles/Execution/gnome-subtitles.exe.config
+++ b/src/GnomeSubtitles/Execution/gnome-subtitles.exe.config
@@ -1,5 +1,7 @@
 <configuration>
 	<dllmap dll="libgtk" target="libgtk-3.so.0" />
-	<dllmap dll="libenchant" target="libenchant.so.1" />
+	<dllmap dll="libenchant" target="libenchant-2.so.2" />
 	<dllmap dll="libgtkspell" target="libgtkspell3-3.so.0" />
+	<dllmap dll="libdl" target="libdl.so" />
+	<dllmap dll="libglib-2.0-0" target="@libglib@/lib/libglib-2.0.so.0" os="linux" />
 </configuration>
```
When launching the binary:
```
Unhandled Exception:
System.DllNotFoundException: libglib-2.0.so.0
  at (wrapper managed-to-native) GLib.Log.g_log_set_default_handler(GLib.Log/LogFuncNative,intptr)
  at GLib.Log.SetDefaultHandler (GLib.LogFunc log_func) [0x0002b] in <3eb93253711f4c08b41956dc83a81a30>:0 
  at GnomeSubtitles.Execution.Executable.Main (System.String[] args) [0x0003a] in <f33d384ba6534837888bffb49690ae3f>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: System.DllNotFoundException: libglib-2.0.so.0
  at (wrapper managed-to-native) GLib.Log.g_log_set_default_handler(GLib.Log/LogFuncNative,intptr)
  at GLib.Log.SetDefaultHandler (GLib.LogFunc log_func) [0x0002b] in <3eb93253711f4c08b41956dc83a81a30>:0 
  at GnomeSubtitles.Execution.Executable.Main (System.String[] args) [0x0003a] in <f33d384ba6534837888bffb49690ae3f>:0
```
