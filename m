From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 17:21:30 +0000
Message-ID: <127736.c875786371@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-875786371
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah OK so `strict:all` turns on `errexit`, which can cause many changes.  (`oil:basic` also turns on `errexit`.)

It's not surprising that turning on `errexit` requires changes to shell code, which aren't strictly necessary for OSH.

If you're NOT running this script under bash with `set -e`, and are not *planning* to, then it could have caused you to change some stuff that isn't strictly necessary, like using `${x:-}` instead of `$x`.

But maybe you are planning to, and it's fine!  It's up to you either way, but I guess I would expect the PR to also set `-e` in bash if that's the case. 

I also wonder if we should turn off `errexit` in `strict:all` but keep it on in `oil:basic`.  I'm open to feedback on that.  Step 1 here is to just run `osh myscript.sh`, and we don't necessarily mention `strict:all`, although I think it's useful: https://github.com/oilshell/oil/wiki/Gradually-Upgrading-Shell-to-Oil

----

Also it's true that if you're going to eventually upgrade to the "OIl language", you want to run with  `errexit`, since we assume it's on.  But it's valid to use OSH without `errexit`.
