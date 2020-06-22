From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on Intel DDX drivers
Date: Mon, 22 Jun 2020 14:36:27 +0000
Message-ID: <91261.rc443605975@nixpkgs.nixlore.dev>
In-Reply-To: <91261.rc443527608@nixpkgs.nixlore.dev>
References: <91261@nixpkgs.nixlore.dev> <91261.rc443527608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91261#discussion_r443605975
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -96,6 +96,44 @@
> [...]
> +   <literal>intel</literal> (provided by the package <package>xf86-video-intel</package>)
> +   and <literal>modesetting</literal> (included in the <package>xorg-server</package> itself).
> +   The default is <literal>modesetting</literal>.
> +  </para>
> +  <para>
> +   The first driver is specific to Intel GPUs but is not recommended by most distribution:
> +   it lacks several modern features (Glamor, 2D graphics acceleration via OpenGL, is not
> +   possible with the latest DRI 3). The package was also last updated in 2015.

This is a point I'm not 100% sure because I've found contrasting information: I came to this conclusion but it may be incorrect, or even nonsense.

xf86-video-intel was the first driver to implement Glamor, back in 2011 (when DRI 3 didn't exist yet). source: [phoronix article](https://www.phoronix.com/scan.php?page=news_item&px=MTAxNDI)

This [page](https://www.freedesktop.org/wiki/Software/Glamor/) mentions the Intel DDX supports Glamor, but I assume it's not updated and talking about DRI 2.

In an arch linux forum [thread](https://bbs.archlinux.org/viewtopic.php?pid=1630467#p1630467) from 2016 I read: 
> modesetting uses glamor for & dri 3 for HW acceleration
> xf86-video-intel uses dri2 and SNA or UXA for HW acceleration.

Which seem to imply it doesn't support Glamor at all.

The Arch wiki article on Intel graphics says
> DRI3 is the default DRI version in xf86-video-intel.

but Glamor is not mentioned anywhere.

Finally, the repository of xf86-video-intel doesn't contain the word "glamor" anywhere and the [manual page](https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel/-/blob/master/man/intel.man) only mentions SNA and UXA methods.
