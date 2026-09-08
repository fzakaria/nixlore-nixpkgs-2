From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain nginx modules fail to build
Date: Tue, 08 Sep 2026 09:58:07 +0000
Message-ID: <182935.c5583201470@nixpkgs.nixlore.dev>
In-Reply-To: <182935@nixpkgs.nixlore.dev>
References: <182935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182935#issuecomment-5583201470
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (IMHO proper) fix was to make nginx modules an actual drv rather than a dumb attribute-set that's somehow hacked into pkgs.nginx.
That way, you can define a sourceRoot, apply patches and whatnot and eventually this is a new store-path that gets fed to nginx. As such you don't run into the issue of nginx modules being subdirs in the first place.

See https://github.com/NixOS/nixpkgs/pull/545717

Closing, IMHO this is fixed.
