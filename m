From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] firefox: 82.0.3 -> 83.0, firefox-esr: 78.4.1esr -> 78.5.0esr, nss: 3.56 -> 3.58, cacert refactor
Date: Wed, 18 Nov 2020 17:29:59 +0000
Message-ID: <104176.c729832910@nixpkgs.nixlore.dev>
In-Reply-To: <104176@nixpkgs.nixlore.dev>
References: <104176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104176#issuecomment-729832910
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > NOTE: Whenever you update this version also update the `cacert` package
> > with a PR to staging. `cacert` is decoupled from this to reduce the
> > amount of unnecessary rebuilds while both a built from the same
> > source project.
> 
> Maybe we could use a script to compare whether this makes a difference and thus avoid generating meaningless rebuilds even on staging. For example, I compared the current difference (3.57 vs 3.59) and the cert bundles are binary equal.
> 
> EDIT: it could be simple... like `cacert.overrideAttrs (a_:{ inherit (nss) src version; })`. (after switching to `pname` to avoid confusion)

Yeah that might work. I've been looking at the script that we run on the source tree and did wonder if we couldn't have a fetcher that extracts just the data that we care about but that would duplicate a lot of the logic that is in the script :/
