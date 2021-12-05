From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS responses are cached
Date: Sun, 05 Dec 2021 05:00:09 +0000
Message-ID: <135888.c986167148@nixpkgs.nixlore.dev>
In-Reply-To: <135888@nixpkgs.nixlore.dev>
References: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-986167148
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://udrepper.livejournal.com/16362.html suggests:

> For all getaddrinfo lookups the TTL value from DNS replies takes precedence over the TTL value from /etc/nscd.conf. The latter is used for services which do not provide a TTL themselves (today all other services). 

i.e. perhaps modifying the `positive-time-to-live` has had no impact because that value is overridden by the DNS TTL.

As an aside, the default `reload-count` of 5 means each DNS query will be queried 5 times. I was surprised to see this query amplification.
