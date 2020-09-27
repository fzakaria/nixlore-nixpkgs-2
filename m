From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wxpython_4_1: init at 4.1.0
Date: Sun, 27 Sep 2020 15:25:10 +0000
Message-ID: <95462.rc495583899@nixpkgs.nixlore.dev>
In-Reply-To: <95462.patch.4f826b4154d7@nixpkgs.nixlore.dev>
References: <95462@nixpkgs.nixlore.dev> <95462.patch.4f826b4154d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95462#discussion_r495583899
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
> @@ -0,0 +1,124 @@
> [...]
> +    substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
> +      --replace '_dlls = dict()' '_dlls = {k: ctypes.CDLL(v) for k, v in [
> +        ("gdk",        "${gtk3}/lib/libgtk-x11-3.0.so"),
> +        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
> +        ("appsvc",     None)
> +      ]}'
> +
> +    # https://github.com/wxWidgets/Phoenix/pull/1584

it's probably better to refer to https://github.com/wxWidgets/Phoenix/pull/1699 as that indicates this change has been upstreamed and can probably be removed at a later point
