From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 10:18:04 +0000
Message-ID: <99345.rc510046689@nixpkgs.nixlore.dev>
In-Reply-To: <99345.rc509841507@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev> <99345.rc509841507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#discussion_r510046689
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
> @@ -127,7 +127,7 @@ in python3Packages.buildPythonApplication rec {
>      gst-plugins-bad
>      gst-plugins-ugly
>      gst-libav
> -    gst-validate
> +    gst-devtools
>    ]);

It hasn't conflicted so far, but independent of it, I cannot start `pitivi`: It fails with the probably unrelated error:
```
Traceback (most recent call last):
  File "/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/bin/..pitivi-wrapped-wrapped", line 169, in <module>
    _run_pitivi()
  File "/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/bin/..pitivi-wrapped-wrapped", line 146, in _run_pitivi
    from pitivi import application
  File "/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/lib/pitivi/python/pitivi/application.py", line 34, in <module>
    from pitivi.mainwindow import MainWindow
  File "/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/lib/pitivi/python/pitivi/mainwindow.py", line 42, in <module>
    from pitivi.medialibrary import AssetThumbnail
  File "/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/lib/pitivi/python/pitivi/medialibrary.py", line 173, in <module>
    class AssetThumbnail(Loggable):
  File "/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/lib/pitivi/python/pitivi/medialibrary.py", line 189, in AssetThumbnail
    EMBLEMS[status].append(GdkPixbuf.Pixbuf.new_from_file_at_size(
gi.repository.GLib.Error: gdk-pixbuf-error-quark: Couldn’t recognize the image file format for file “/nix/store/0qk27xn3za106wpg4l3miiqgfqhdk9s4-pitivi-0.999/share/pitivi/pixmaps/asset-proxied.svg” (3)
```
