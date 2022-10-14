From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus Audio/Video Properties: Your GStreamer installation is missing a plug-in.
Date: Fri, 14 Oct 2022 12:38:34 +0000
Message-ID: <195936.c1278954466@nixpkgs.nixlore.dev>
In-Reply-To: <195936@nixpkgs.nixlore.dev>
References: <195936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1278954466
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The panel does not need Totem any more these days, the name contains Totem because it was originally part of Totem but it has been moved to Nautilus.

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/53631.

Until that is resolved, you can set the following:

```nix
environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
  pkgs.gst_all_1.gst-plugins-good
  pkgs.gst_all_1.gst-plugins-bad
  pkgs.gst_all_1.gst-plugins-ugly
  pkgs.gst_all_1.gst-plugins-libav
]
```

You will need to re-log for the environment variable to be available to applications.
