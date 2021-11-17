From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 19:17:14 +0000
Message-ID: <146406.c971895383@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-971895383
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a weird thing: if I try to resolve a name for a device that does not exist in the network, I do see an ordinary mdns name resolution query as the first thing. (Then it returns nothing, the nscd socket read times out, and the same thing happens: NSS, error).

So, it looks like the mdns module somehow _knows_ that this device exists, so it does not try to resolve its name with an `A` query. Instead, as one can see in the tcpdump, it verifies(?) the address by making reverse `PTR` query (which, apparently, `umdns` on my router ignores).
