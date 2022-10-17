From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Mon, 17 Oct 2022 17:18:36 +0000
Message-ID: <195744.c1281196569@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1281196569
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should that substitute be /etc/X11/xkb/ instead?

No, it's supposed to use the $XKB_CONFIG_ROOT variable, which is set by a NixOS module. /etc/X11/xkb is not expected to exist, in general. I'm not sure why it's being ignored.

EDIT:
I looked at the xkbcommon source and indeed `XKB_CONTEXT_NO_DEFAULT_INCLUDES` disables loading layouts from `$XDG_DATA_HOME/xkb`, `/etc/X11/xkb`, and `$XKB_CONFIG_ROOT` too. That line has been in the chromium source since 2015, though.
