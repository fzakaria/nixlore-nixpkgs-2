From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 10 Mar 2024 13:09:41 +0000
Message-ID: <248547.c1987224294@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987224294
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that helped a lot @oxij I can now see why there isn't really a way to do this with the existing interface.

I have some concern about ENV var inheritance causing problems for child processes (overwriting the default all the way down) but any solution to that (while keeping fallback) would add a lot of complexity.

I think I would be in favor of combining a bit of @SomeoneSerge 's ideas by running an experiment with this. 
- Somehow making this clear that its a very experimental will-be-redone/broken feature. 
- Ask some people to test it (you're already +1 on finished-testing @oxij). If the results are good for some period of time, we can present them to the glibc team and say "it works, its needed, let's discuss finishing touches and considerations, and make it official"
- Then end/merge the experimental branch back into main once the feature lands in glibc.

If that is impractical, then I'm still leaning on the side of waiting for glibc to change. I've seen plently of times where stuff gets "ahead of the spec" only for the ahead-of-spec thing to cause headaches once the spec catches up. Like a JS library hacking in the `.flatten` method, then later the official spec had to call it `.flat` to not break all the existing stuff. Or the CSS properties `-moz-fill-available` piling onto the internal complexity, supported forever, adding maintainace overhead, even though `fill-available` is now the spec standard.
