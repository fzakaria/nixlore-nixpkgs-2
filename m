From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.22.4 -> 1.22.5
Date: Sat, 05 Aug 2023 22:09:11 +0000
Message-ID: <245736.c1666621798@nixpkgs.nixlore.dev>
In-Reply-To: <245736@nixpkgs.nixlore.dev>
References: <245736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245736#issuecomment-1666621798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting here relevant upstream source code links and information:

- `gst-plugins-good` is missing "viv_fb" headers that are found in [`gst-plugins-base` repo](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/tree/1.22.5/subprojects/gst-plugins-base/?ref_type=tags) - dependency of `gst-plugins-good`.
- Description of some relevant meson options: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.22.5/subprojects/gst-plugins-base/meson_options.txt#L11
- The meson file that decides whether the "viv_fb" header files will be installed: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.22.5/subprojects/gst-plugins-base/gst-libs/gst/gl/meson.build#L932 .

The logic there seems pretty complicated, but we need to figure it out, and make our build install those files.
