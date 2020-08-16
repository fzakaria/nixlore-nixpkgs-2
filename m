From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sun, 16 Aug 2020 18:02:33 +0000
Message-ID: <95412.c674557729@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-674557729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it gets the installation path from pkg-config.

Looking at

https://github.com/rilian-la-te/vala-panel-appmenu/commit/88670087e2d6df24c0aec521680a6e28d2e4773a#diff-cc995e395ef61a60d3fed19e66fe9ca8R42
https://github.com/rilian-la-te/vala-panel-appmenu/commit/88670087e2d6df24c0aec521680a6e28d2e4773a#diff-2e797d7dc74fd47eb280e1b101cf2105R5

You should be able to override it by setting `PKG_CONFIG_GTK__3_0_LIBDIR = "${placeholder "out"}/lib";`. That is if you use `meson` and `ninja`. (not sure if `cmake` uses the same but Meson is nicer anyway.)
