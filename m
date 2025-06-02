From: "youyoumu" <youyoumu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide GStreamer installation lacks access to basic plugins
Date: Mon, 02 Jun 2025 07:33:08 +0000
Message-ID: <187765.c2929221421@nixpkgs.nixlore.dev>
In-Reply-To: <187765@nixpkgs.nixlore.dev>
References: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765#issuecomment-2929221421
X-GitHub-Login: youyoumu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in addition to adding these to my `environment.systemPackages`
```nix
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav
    gst_all_1.gst-vaapi
```

i also need to add the lib path to `GST_PLUGIN_SYSTEM_PATH_1_0` env

```nix
  environment.variables.GST_PLUGIN_SYSTEM_PATH_1_0 = pkgs.lib.mkForce (
    pkgs.lib.concatStringsSep ":" [
      "${pkgs.gst_all_1.gstreamer}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-base}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-good}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-bad}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-ugly}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-libav}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-vaapi}/lib/gstreamer-1.0"
    ]
  );
```

this will make some application like [Kooha](https://github.com/SeaDve/Kooha) and [Gnome Shell's screencast](https://help.gnome.org/users/gnome-help/stable/screen-shot-record.html.en) to be able to record as `.mp4` instead of `.webm` only.
ps: i don't know if this a good idea, since in NixOS a library shouldn't be system-wide?
