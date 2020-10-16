From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfan: fails to build: setoper.h: No such file or directory
Date: Fri, 16 Oct 2020 05:33:14 +0000
Message-ID: <100622.c709800119@nixpkgs.nixlore.dev>
In-Reply-To: <100622@nixpkgs.nixlore.dev>
References: <100622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100622#issuecomment-709800119
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your survey, @nixinator!

The long-term solution would be fixing gfan upstream, given that this is not Nix-specific. The current Makefile assumes that, if cddlib headers are prefixed, the prefix is `cdd/` instead of `cddlib/`. A variable to change the prefix will help every package maintainer IMHO. However, adding a patch to gfan just altering `cdd/` with `cddlib/` into nixpkg may be fine for now.

I will try to address it next week but feel free to make a PR if it is urgent for anyone. 😉
