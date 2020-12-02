From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Wed, 02 Dec 2020 11:43:25 +0000
Message-ID: <105680.c737178657@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-737178657
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we should have a setup hook for `gnutar` that exports these options by default using `TAR_OPTIONS`.
> 
> ```
> TAR_OPTIONS="--mtime="@$SOURCE_DATE_EPOCH" --sort=name ${TAR_OPTIONS:-}"
> ```

I think that might be a good idea if we encounter this a few more times on the r13y journey. Right now it is the only place we've seen that being required?
