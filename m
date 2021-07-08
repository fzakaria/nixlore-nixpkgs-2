From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 08 Jul 2021 07:46:10 +0000
Message-ID: <129442.c876212507@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-876212507
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting those variables to `environment.sessionVariables` does indeed seem to work. The Fcitx5 module in NixOS already sets the `*_IM_MODULE` variables... but it does that using `environment.variables`, which should probably be changed. Does `environment.sessionVariables` work in X11 environments? Not sure what the right place for setting `NIX_PROFILES` would be but I'm pretty sure it's not in the Fcitx5 module.
