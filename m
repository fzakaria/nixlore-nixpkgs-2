From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webfontkitgenerator: init at 1.0.3
Date: Thu, 16 Feb 2023 22:01:52 +0000
Message-ID: <208409.c1433776008@nixpkgs.nixlore.dev>
In-Reply-To: <208409@nixpkgs.nixlore.dev>
References: <208409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208409#issuecomment-1433776008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin fails with `FileNotFoundError: [Errno 2] No such file or directory: 'gtk-update-icon-cache'`

That means `gtk3` is missing in `nativeBuildInputs`. Ideally, they would switch to `gtk4-update-icon-cache` in [`build-aux/meson/postinstall.py`](https://github.com/rafaelmardojai/webfont-kit-generator/blob/aed82805560b1becc6b1e86d2d2712633761425f/build-aux/meson/postinstall.py#L13) or, better, switch to Meson’s `gnome.post_install` function ([example](https://gitlab.gnome.org/GNOME/gnome-logs/-/merge_requests/46)).
