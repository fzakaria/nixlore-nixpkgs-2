From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Tue, 11 Jul 2023 23:38:10 +0000
Message-ID: <242920.c1631644056@nixpkgs.nixlore.dev>
In-Reply-To: <242920@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#issuecomment-1631644056
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that actually work? I would not expect it to.

You will need to replace the config tool check with a pkg-config-based one here: https://gitlab.gnome.org/GNOME/libxslt/-/blob/cc9627b41d40f543cde1c6224b197584ac97e3ad/configure.ac#L219
See https://autotools.info/pkgconfig/pkg_check_modules.html for more info.

And then add `autoreconfHook` to `nativeBuildInputs`.
