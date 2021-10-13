From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_1_all.gst-plugins-{bad,good}: Remove gstreamer dev output from closures
Date: Wed, 13 Oct 2021 20:55:09 +0000
Message-ID: <114486.c942712982@nixpkgs.nixlore.dev>
In-Reply-To: <114486@nixpkgs.nixlore.dev>
References: <114486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114486#issuecomment-942712982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the issue is that [`gstbitwriter.h` header](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/main/subprojects/gstreamer/libs/gst/base/gstbitwriter.h) uses GLib’s `g_assert` macro, which wants to print `__FILE__` on assertion failure. And it looks like the assertions can and should be disabled on stable releases: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/7b8d74c15bb817c65c06c63580dae3633a914841
