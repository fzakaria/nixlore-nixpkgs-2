From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker-miners, gnome-music: add some gstreamer plugins
Date: Fri, 20 May 2022 09:46:50 +0000
Message-ID: <165923.c1132701149@nixpkgs.nixlore.dev>
In-Reply-To: <165923@nixpkgs.nixlore.dev>
References: <165923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165923#issuecomment-1132701149
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like gst-libav are pulled in through totem and evince anyway so it will not affect the closure size of the ISO.

Not sure how gstlibav works with regards to tag support and priorities but at least some of the plug-ins are already needed for [writeback support](https://gitlab.gnome.org/GNOME/tracker-miners/-/blob/732fa4b03bff8aaecacfdd0a7dad695d2c90b477/src/tracker-writeback/tracker-writeback-gstreamer.c):

- good for flactag
- bad for id3mux
