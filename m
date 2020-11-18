From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad-1.18.0 does not build on Darwin
Date: Wed, 18 Nov 2020 01:52:35 +0000
Message-ID: <104062.c729324330@nixpkgs.nixlore.dev>
In-Reply-To: <104062@nixpkgs.nixlore.dev>
References: <104062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104062#issuecomment-729324330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs `-Dv4l2codecs=disabled` in `mesonFlags` on Darwin, looking at:

https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/blob/33fcb0faf028abc312524d7bbe045322068e63b3/sys/v4l2codecs/meson.build#L12
