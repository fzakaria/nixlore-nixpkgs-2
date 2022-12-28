From: "desmond-git" <desmond-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus Audio/Video Properties: Your GStreamer installation is missing a plug-in.
Date: Wed, 28 Dec 2022 20:34:40 +0000
Message-ID: <195936.c1366902737@nixpkgs.nixlore.dev>
In-Reply-To: <195936@nixpkgs.nixlore.dev>
References: <195936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1366902737
X-GitHub-Login: desmond-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am having the same issue.
> > When I try to use the option from @jtojnar but but I get error "error: undefined variable 'lib'"
> > So how do I make this work? Noob here -_-
> 
> You'll probably need to add the argument `lib` to the top of your configuration file. See my commit above for how I actually did this.

You are right. I missed that one.

This works:
```

{ config, lib, pkgs, ... }:

environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" (with pkgs.gst_all_1; [
  gst-plugins-good
  gst-plugins-bad
  gst-plugins-ugly
  gst-libav
]);
```

Thanks
