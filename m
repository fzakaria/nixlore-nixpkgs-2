From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sun, 14 Jun 2020 14:39:24 +0000
Message-ID: <90257.c643775679@nixpkgs.nixlore.dev>
In-Reply-To: <90257@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#issuecomment-643775679
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I added the backoff-retry mechanism at some point to work around that. Doesn't that work anymore?
> > 
> > 
> > not with the default value of `--proc` (and probably only when git repositories are already cached locally), I had to lower it and try a couple of times.
> > Or maybe it's because I already did a bunch of requests before doing a full run, or GitHub doesn't like my IP range, who knows
> 
> That's a shame. The way we currently do things definitely isn't idea. Once we have nixpkgs-update do the package set updates, we could also start using the proper API for everything else the script does.
> 
> > > As long as vim plugin updates are manual, I'd prefer to keep the friction as low as possible so that people will keep doing it.
> > 
> > 
> > Understandable. Should I close this PR?
> 
> I have my concerns, but I don't want to block this PR alone. I'm curious what @jonringer, @teto or @evanjs think.
> 
> Another approach would be to conditionally only fetch descriptions if the oauth token is set. That would mean that the descriptions would sometimes be available, sometimes not (depending on who last made the update). Might be confusing.
> 
> If you do want to invest some time into improving the vim plugin infrastructure on nix, consider working on the nixpkgs-update integration. @ryantm has previously [said](https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-605290297) that he would be open to contributions there.

I think we actually need to switch to `GITHUB_TOKEN` because github also sets tight rate limits when cloning repositories or fetching rss feeds, which breaks parallel downloads. If we get descriptions that's another plus making having to generate a token.
