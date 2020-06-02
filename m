From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Tue, 02 Jun 2020 18:25:35 +0000
Message-ID: <89310.c637724747@nixpkgs.nixlore.dev>
In-Reply-To: <89310@nixpkgs.nixlore.dev>
References: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310#issuecomment-637724747
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derp just saw this - I dropped a massive response in https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-637721009

> A lot of packages[1] now have to override dependencies using overrideModAttrs. In my opinion this is a serious regression since we now push the task of solving dependency problems to our package maintainers, previously the build-script was able to do this automatically.

I think I wrote almost all of those patches and it wasn't too bad. Mostly we're copying a couple more files into the vendor directories (which would have been impossible with the go module approach).

tinygo, jenkinsx and one other package (that I can't remember) were really painful. Most packages (300+ I think) were actually automatically migrated + mostly just worked.

Most overrideModAttrs options are pretty small (and maybe I should go see if I can make them top line options).

> I also don't understand why those huge vendor.patch-files are needed, in that case I think that it's even easier to just use a generated deps.nix. To be fair, this seems to be only relevant for documize-community atm where I was able to remove it during the last update[2].

They shouldn't be?

I thought @Mic92 had me drop almost all of these. My memory is that one binary used gomock which didn't build, so I did a patch on the source. When I get some time I'll see if I can go find the vendor patches and see what the big ones are + why they are present.

I don't think anyone has objections to deps.nix, just a lack of time to implement it :)

> I'd like to know why those hacks are even needed and discuss about better alternatives (AFAICS modSha256 will be removed in the upcoming release and we now seem to prefer buildGoModule over buildGoPackage).

In general these patches are needed because go mod vendor doesn't work cleanly on upstream :)
