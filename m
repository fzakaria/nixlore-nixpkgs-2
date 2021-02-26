From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_1_all.gst-plugins-{bad,good}: Remove gstreamer dev output from closures
Date: Fri, 26 Feb 2021 20:03:26 +0000
Message-ID: <114486.c786865510@nixpkgs.nixlore.dev>
In-Reply-To: <114486@nixpkgs.nixlore.dev>
References: <114486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114486#issuecomment-786865510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. Looks like in all tree cases it contains a reference to https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.18.2/libs/gst/base/gstbitwriter.h.

And it seems to be surrounded by assertion code so maybe `g_assert` leaves it there? Though in that case I would expect it to be much more common.
```ShellSession
$ nix why-depends --all -f . gst_all_1.gst-plugins-good gst_all_1.gstreamer.dev
/nix/store/pxllnya3hix7pd5rvwzmdf5kgs9wh16n-gst-plugins-good-1.18.2
└───lib/gstreamer-1.0/libgstrtpmanager.so: …bit_capacity >> 3))../nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev/include/gs…
    → /nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev
$ strings /nix/store/pxllnya3hix7pd5rvwzmdf5kgs9wh16n-gst-plugins-good-1.18.2/lib/gstreamer-1.0/libgstrtpmanager.so | rg -C 3 /nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev/include/gs
packet-chunks:
twcc-header:
cur_byte <= (bitwriter->data + (bitwriter->bit_capacity >> 3))
/nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev/include/gstreamer-1.0/gst/base/gstbitwriter.h
bit_offset < 8 && bitwriter->bit_size <= bitwriter->bit_capacity
new_bit_size && ((new_bit_size & __GST_BITS_WRITER_ALIGNMENT_MASK) == 0)
bitwriter->bit_size <= bitwriter->bit_capacity
$ nix why-depends --all -f . gst_all_1.gst-plugins-bad gst_all_1.gstreamer.dev
/nix/store/zipzbq8cqssl5pr4w3z9hxdamb6qmwj4-gst-plugins-bad-1.18.2
└───lib/gstreamer-1.0/libgstdvbsubenc.so: …bit_capacity >> 3))../nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev/include/gs…
    lib/libgstcodecparsers-1.0.so.0.1802.0: …bit_capacity >> 3))../nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev/include/gs…
    → /nix/store/hfixjawbv6s4bzyqfrzz0dbp6lybncqf-gstreamer-1.18.2-dev
```
