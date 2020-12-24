From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: install gstreamer plugins
Date: Thu, 24 Dec 2020 09:39:00 +0000
Message-ID: <107489.c750825148@nixpkgs.nixlore.dev>
In-Reply-To: <107489@nixpkgs.nixlore.dev>
References: <107489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107489#issuecomment-750825148
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of research, I found that gstreamer can definitely pick up new sinks and sources automatically.  See the documentation for [autoaudiosink](https://gstreamer.freedesktop.org/documentation/autodetect/autoaudiosink.html):

> It does so by scanning the registry for all elements that have "Sink" and "Audio" in the class field of their element information, and also have a non-zero autoplugging rank.

However this does not apply to pipewiresink (yet?) because it has the Sink/Video class, and its autopluggin rank is 0.

I'm not looking forward to add `pipewire.lib` as a buildInput to all gstreamer-based applications once pipewiresink becomes autopluggable though..

In retrospect, I'm not sure if this PR is really that useful after all.  If you want to use `gst-launch-1.0` you need `gst_all_1.gst-plugins-{base,good,bad,ugly}` anyhow and then you can just add `pipewire.lib` to the list.
