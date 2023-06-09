From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: init at unstable-2023-06-07
Date: Fri, 09 Jun 2023 15:34:14 +0000
Message-ID: <236629.c1584778591@nixpkgs.nixlore.dev>
In-Reply-To: <236629@nixpkgs.nixlore.dev>
References: <236629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236629#issuecomment-1584778591
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just build this locally and music playback is not working. Clicking on any song on the startpage produces
> 
> ```
> Gjs-Console-Message: 15:49:40.576: Error:  {} ../gst/playback/gsturidecodebin.c(1487): gen_source_element (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin1
> Gjs-Console-Message: 15:49:40.596: Error:  {} ../gst/playback/gsturidecodebin.c(1487): gen_source_element (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin2
> ```
> 
> and then clicking the play button again results in
> 
> ```
> (com.vixalien.muzika:466746): Gjs-CRITICAL **: 15:49:48.575: JS ERROR: Error: Failed to play
> play@resource:///com/vixalien/muzika/js/main.js:18828:13
> play_pause@resource:///com/vixalien/muzika/js/main.js:18853:12
> activate@resource:///com/vixalien/muzika/js/main.js:18775:16
> main@resource:///com/vixalien/muzika/js/main.js:19264:14
> run@resource:///org/gnome/gjs/modules/script/package.js:206:19
> @file:///nix/store/qrmvzpaklrnilnx1x6mc4cjyy6h6mc3j-muzika-unstable-2023-06-07/bin/.com.vixalien.muzika-wrapped:23:40
> @file:///nix/store/qrmvzpaklrnilnx1x6mc4cjyy6h6mc3j-muzika-unstable-2023-06-07/bin/.com.vixalien.muzika-wrapped:29:6
> ```
> 
> Also `Preferences` in the burger menu is grayed out for me.

also had issues with playback and changed buildInputs to

```
  buildInputs = [
    gjs
    glib-networking
    gst_all_1.gst-plugins-base
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gtk4
    libadwaita
    libsoup_3
  ];
```

Not sure which codecs are required but with this it is working for me. This app is in early development so I guess it is fine that some things are not implemented yet.
