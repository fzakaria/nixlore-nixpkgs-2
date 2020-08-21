From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 21 Aug 2020 18:16:29 +0000
Message-ID: <95098.rc474854021@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473249784@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474854021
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

I did just that with a patch. It builds fine but the `gnome-subtitles` executable complains about not finding `libglib-2.0.so.0` and I tried fixing that by adding:
`<dllmap dll="libglib-2.0-0" target="libglib-2.0.so.0" />`
But it does not work.

The patch I applied:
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
+	<dllmap dll="libglib-2.0-0" target="libglib-2.0.so.0" />
 </configuration>

```
