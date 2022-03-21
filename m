From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive can't capture sound
Date: Mon, 21 Mar 2022 20:57:28 +0000
Message-ID: <148007.c1074410321@nixpkgs.nixlore.dev>
In-Reply-To: <148007@nixpkgs.nixlore.dev>
References: <148007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148007#issuecomment-1074410321
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by phonon gstreamer backend not being able to find it's plugins. The KDE [Kamoso](../blob/master/pkgs/applications/kde/kamoso.nix#L36) package has a hack to set `GST_PLUGIN_PATH` to get around this. Doing the same for kdenlive makes it work for me
```
nix run '(with import <nixos> {}; kdenlive.overrideAttrs (attrs: { qtWrapperArgs = attrs.qtWrapperArgs or [] ++ [ "--prefix GST_PLUGIN_PATH : ${ lib.makeSearchPath "lib/gstreamer-1.0" (with gst_all_1; [  gstreamer gst-libav gst-plugins-base gst-plugins-good gst-plugins-bad ]) }" ]; } ))' --command kdenlive
```
The odd thing about all this though is that my reading of the phonon gstreamer backend [nix file](../blob/master/pkgs/development/libraries/phonon/backends/gstreamer.nix#L31) is  that it should be patched to be able to find its plugins without this.

I could provide a patch that does the above, but I am going to @ttuegel as the person who committed the gstreamer backed plugin patch to see if there is some more fundamental issue with the phonon gstreamer backed path hack that should be fixed instead.
