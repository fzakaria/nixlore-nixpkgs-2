From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Thu, 06 Aug 2020 21:47:43 +0000
Message-ID: <94444.c670208347@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-670208347
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos Hmm, why is it then that launching chromium as provided by cachix from https://github.com/colemickens/nixpkgs-chromium starts with failed to load driver: iris if it is provided by default on unstable?

Try launching it with `export LIBGL_DEBUG=verbose`. Could be due to incompatible versions like in https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-667942575 (I assume that occasionally happens after `glibc` updates but I didn't have a closer look).

> The segfault only occurs if I specify

Yes just drop that part.

> Removing this just results in all of the applications that want to use Iris not finding it, such as Chromium.

Most likely not all, only the ones that are from a newer Nixpkgs revision than Mesa. And technically they most likely find `iris` but fail to load it.
