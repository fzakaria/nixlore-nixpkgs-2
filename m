From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 16:25:45 +0000
Message-ID: <96697.c684978814@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-684978814
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the font directory is currently unset (`--with-default-font-path=""`).
You make it default to something more sensible, but it shouldn't be NixOS-specific: Nixpkgs is intended to be used on other platforms as well.
As you said, it could also be overriden from the fontdir module but it would make the build of xwayland depend on `config.fonts.fonts`, which is not a good idea (rebuild every time you add/remove/update a font).

I would open an issue or ask [upstream](https://gitlab.freedesktop.org/xorg/xserver) why it's ignoring the `FontPath`.
