From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hoogleLocal: build database locally
Date: Wed, 23 Mar 2022 00:13:09 +0000
Message-ID: <165337.c1075773049@nixpkgs.nixlore.dev>
In-Reply-To: <165337@nixpkgs.nixlore.dev>
References: <165337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165337#issuecomment-1075773049
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This gets the hoogle database to being built locally, which speeds up remote builder situation for hoogle databases.

Is this really true?  In my experience building a hoogle database can take an annoyingly long time.

It is generally the type of thing I like to do in CI and then just download.

> Also in this specific case, because there is no db generation caching, every combination of packages requires a new hoogle database to be generated, which means no substituter will have your exact configuration, which means asking the substituter is a waste of time usually.

What about the case where I have my own cache, and I know exactly what it going to be in it?  This is a common case for people using Nix professionally (having a company-wide cache).
