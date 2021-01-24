From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-plugins-good: Add optional qt5Support
Date: Sun, 24 Jan 2021 16:37:50 +0000
Message-ID: <110608.c766391089@nixpkgs.nixlore.dev>
In-Reply-To: <110608@nixpkgs.nixlore.dev>
References: <110608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110608#issuecomment-766391089
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've investigated a bit the `lrelease` situation. This is a tool needed to compile translation files used by Qt applications.
I looked at the gst-plugins-good [sources](https://github.com/GStreamer/gst-plugins-good/blob/master/ext/qt/qtplugin.pro) and found no mentions of translation (no `TRANSLATIONS` variable in the .pro or .ts files). Since the project builds and works without it I assume the meson message (`Program lrelease found: NO`) is a product of some default template/code generation but it can be ignored.

I think `lreleaseSupport` and qttools can be removed entirely.
