From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puddletag: 2.0.1 -> 2.1.1
Date: Wed, 09 Mar 2022 05:40:14 +0000
Message-ID: <163331.c1062573615@nixpkgs.nixlore.dev>
In-Reply-To: <163331@nixpkgs.nixlore.dev>
References: <163331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163331#issuecomment-1062573615
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> If you have a working version that you prefer, why not use yours?
> More generally, it would be great to have better ways of avoiding duplicate work in Nixpkgs...

I was lazy.... I should obviously have pushed it upstream, but put it off as I wanted to write some comments and needed to split out chromaprint.

Not great reasons I admit, but thank you for the push to do it.

One thing, just because I happen to be maintaining puddletag in nixpkgs doesn't mean that my arguments carry more weight, so I would like to hear your thoughts on my approach. I'm not married to it, but I think it makes more sense because:

1. we're separating the "override versions because upstream wants it" and "override versions because it happens to be what upstream was built against"

2. I think it's clearer when defining a variable that contains what we are overriding, rather than defining it in the phase where we are acting on it. In my approach postPatch doesn't contain any data - only the actions on said data.

It's not that one is inherently better - I just personally subscribe to the "principle of least surprise".

Lastly, I took the liberty of adding you in as a maintainer for puddletag. Hope you're OK with that.
