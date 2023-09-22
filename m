From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 22 Sep 2023 01:06:58 +0000
Message-ID: <216245.c1730587155@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1730587155
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I was just updating it and enabled that rubberstamp module and decided to use the `hotkey` setting but when I go to use it, Howdy complains that the hotkey module is missing the python module `keyboard` and it can be installed with pip. This needs to be included as a dependency for howdy to run properly (or else the system might get locked out like what almost happened to me 😓 )

--Edit--
Also, I was trying to open the program from the desktop icon but it's not opening. In the `journalctl`, it says "the command could not be found"
--Edit 2--
> Not sure about the segfault, haven't encountered it.

Here's what the logs are saying in the terminal:
```
sudo howdy-gtk

(init.py:11926): dbind-WARNING **: 20:13:41.354: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
[ WARN:0@0.087] global cap_gstreamer.cpp:1164 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
[ERROR:0@0.087] global cap.cpp:164 open VIDEOIO(GSTREAMER): raised OpenCV exception:

OpenCV(4.7.0) /build/source/modules/videoio/src/cap_gstreamer.cpp:1458: error: (-215:Assertion failed) uridecodebin in function 'open'


/nix/store/izpvqwz9l6y4xk8yzf9l1lkqpbia9xz7-howdy-unstable-2023-09-14/bin/.howdy-gtk-wrapped: line 3: 11926 Segmentation fault      (core dumped) env python3 "/nix/store/izpvqwz9l6y4xk8yzf9l1lkqpbia9xz7-howdy-unstable-2023-09-14/lib/howdy-gtk/init.py" "$@"
```
With the last line being when the segmentation fault occurs, and it occurs only when im trying to add a new model to Howdy
