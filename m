From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `nix-prefetch-url --unpack` command and `fetchzip` derivation do not agree on the sha256
Date: Wed, 07 Jul 2021 09:27:00 +0000
Message-ID: <111508.c875445425@nixpkgs.nixlore.dev>
In-Reply-To: <111508@nixpkgs.nixlore.dev>
References: <111508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111508#issuecomment-875445425
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To recap what I wrote in https://github.com/NixOS/nix/issues/4499#issuecomment-875442864 on the other side:

The issue comes from the fact that the archive contains a unicode path name (a file called `αβ`). Because the environment of the `fetchzip` builder isn’t UTF-8-aware, this name is mangled as `#U03b1#U03b2`, leading to the hash difference between both.

I guess the right solution is to set a utf-8 locale in `fetchzip`, assuming that this doesn’t break (too many) existing packages.
