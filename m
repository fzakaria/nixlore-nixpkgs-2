From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Mon, 14 Sep 2020 21:49:19 +0000
Message-ID: <97996.c692332560@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692332560
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since it is deprecated it seems like it would make sense to keep the definition in the package that requires it, so it can be removed once it isn't needed any more, but this is used by at least 2 used packages, also the expression might deviate significantly from the new version, would that end up being too verbose keeping in a per-use override? Would it be better to add a separate pythonPackages.bcrypt_3_1, and use that in these packages?

I took about 10 mins and looked at usages of bcrypt throughout nixpkgs. In the applications that need it, ``bcrypt`` is always overridden to a version ``~3.1.7`` (e.g. ``home-assistant``). I think this is probably the path that you should take. I wouldn't worry about long derivation overrides, most seem to be pretty short.

pinging maintainer of ``bcrypt`` @domenkozar
