From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Thu, 09 Dec 2021 08:56:41 +0000
Message-ID: <144779.c989642734@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-989642734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would have to set it to `/` and hope nothing breaks (I have seen programs that did not like paths starting with `//`, not sure how common that is). Also, if we set `DESTDIR` we will lose other hooks like `glib-compile-schemas` in many apps – we would need to re-add those manually or create a hook similar to what Debian has.
