From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkcut does not start CUPS print jobs
Date: Tue, 20 Jul 2021 06:54:04 +0000
Message-ID: <130351.c883138930@nixpkgs.nixlore.dev>
In-Reply-To: <130351@nixpkgs.nixlore.dev>
References: <130351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130351#issuecomment-883138930
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, that should be it. I always assumed `patchShebangs` was ran automatically in most cases to fix the issue of hardcoded `/usr/bin` references, Is this not the case here?

That should indeed run automatically, but only covers the `#!` line of executable scripts. In this case `'lpr'` was just passed as a parameter to `reactor.spawnProcess` somewhere inside the python plugin, so that's hard to detect automatically ;)
