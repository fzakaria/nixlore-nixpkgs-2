From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sat, 12 Jun 2021 10:05:07 +0000
Message-ID: <126611.c860031565@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-860031565
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't we still want an `x11Support` flag for cairo?

Yeah, that is still a problem. Looks like it supports hardware acceleration through X Render Extension and I am not sure if that can be used for headless rendering.

But you will definitely want gobject-introspection annotations for cairo. E.g. to be able to use cairo from Python through pygobject.

I am thinking of splitting it to two different packages rather than outputs. Will be hard to test, though.
