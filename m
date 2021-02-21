From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Pull in the mime-types database
Date: Sun, 21 Feb 2021 15:29:20 +0000
Message-ID: <113908.c782875902@nixpkgs.nixlore.dev>
In-Reply-To: <113908@nixpkgs.nixlore.dev>
References: <113908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113908#issuecomment-782875902
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to refer to mime-types purely, or impurely? To me this seems like something may want to load impurely, but not necessarily. https://wiki.debian.org/MIME/etc/mime.types

I think we should do it purely, given that unexpected changes (or entirely-missing files) can break applications, like it did for me with `mat2`.  This way, we know that Python applications use the same MIME types DB at runtime as when they were built and tested.

> > PS: There seems to be unrelated breakage, when I try to evaluate the updated derivations:
> 
> This eval error is because `python3` is needed for bootstrapping, and the bootstrapping closure can only use `builtins.fetchurl` for fetching. `mime-types` uses `fetchzip`, so this won't work. Maybe we do not need `fetchzip`.

Oooh, thanks.  The error message was rather cryptic.
