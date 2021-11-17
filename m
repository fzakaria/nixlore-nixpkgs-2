From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 18:51:06 +0000
Message-ID: <146406.c971873018@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-971873018
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a fun fact: glibc makes no distinction between nscd being unavilable/unusable and a timeout. Another fun fact is that there is absolutely no documentation on nscd, oh well.

So what happens in strace, is this:

* glibc uses `GETFDHST` to request a file descriptor for nscd’s in-memory cache.
* On the first query, this cache does not contain the name, so it makes a `GETAI` request, which, I think(?), is supposed to perform an actual dns (mdns) query and return the actual results.
* In the case of a simple DNS query, nscd quickly returns a result (either the address or an error) and we are done.
* In the case of an mDNS query, nscd does... something for a long time? We hit a timeout, glibc thinks that nscd is unavailable and falls back to its standard NSS stuff.
* I suspect the mDNS query keeps being executed nevertheless and so the name ends up in the cache, hence immediately retried query succeeds.
