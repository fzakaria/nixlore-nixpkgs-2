From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of `pinentry` with "curses" flavour fails with due to missing `cairo-xlib` package
Date: Mon, 31 May 2021 16:28:41 +0000
Message-ID: <124753.c851587531@nixpkgs.nixlore.dev>
In-Reply-To: <124753@nixpkgs.nixlore.dev>
References: <124753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124753#issuecomment-851587531
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nice catch! This `noXlibs` environment option seems to be the culprit indeed, since it disables X11 support in Cairo:

https://github.com/NixOS/nixpkgs/blob/38fce8ec004b3e61c241e3b64c683f719644f350/nixos/modules/config/no-x-libs.nix#L30
