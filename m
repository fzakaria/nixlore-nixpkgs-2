From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.geojson: unmark as broken
Date: Thu, 18 Jun 2020 12:40:09 +0000
Message-ID: <90677.c645991390@nixpkgs.nixlore.dev>
In-Reply-To: <90677@nixpkgs.nixlore.dev>
References: <90677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90677#issuecomment-645991390
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can conceptually work around this. We have over 6000 packages from hackage marked as broken. Since there is no way to depublish anything on hackage, a lot of them are probably really of no relevance to anyone.
We need to compromise somewhere, but letting users run without a warning into compiling Haskell packages which then fail at any (possibley) very late point in the process, seems like a no-go for me.

What we should think about is better tooling. I had the idea about a database exposed via a webpage, that shows all haskellPackages and which of them are marked broken. Then in that list we could (if we had the build power) display if it builds despite the broken flag. (Maybe we could make this pull based? Offer a button to trigger a built?) And we could actually offer a button which creates a PR to remove the broken flag. Just toying around here, not sure when I would have the time to implement something like that.
