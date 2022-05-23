From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd doesn't seem to sync if the clock is too far off (DNSSEC?) - thus breaking all DNS
Date: Mon, 23 May 2022 22:24:59 +0000
Message-ID: <174173.c1135196641@nixpkgs.nixlore.dev>
In-Reply-To: <174173@nixpkgs.nixlore.dev>
References: <174173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174173#issuecomment-1135196641
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit seems to indicate that it should bypass DNSSEC for timesyncd. This would get my clock back in sync, thus resolving DNSSEC errors for the rest of the system. But timesyncd isn't doing its job. I assume that's because: date wrong -> dnssec failure. But maybe `timesyncd` also fails if the clock is just too askew?

I'll try to look more later, maybe I have to opt-in large corrections? Seems a bit weird to me. Or do we maybe use timesyncd in a non-standard way?
