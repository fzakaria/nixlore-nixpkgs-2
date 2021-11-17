From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 20:57:59 +0000
Message-ID: <146406.c972010695@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-972010695
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think the issue is indeed the of the PTR record. And the reason I did not see any queries is that a lot of stuff gets cached in Avahi. So, I shouldn’t have focused on nscd so much, but rater on Avahi.

```
› avahi-resolve -a $ap
```

returns immediately when Avahi is running on the router, since it publishes its PTR record, which gets cached by Avahi on the laptop. With `umdns` no PTR record is published, so this command times out.

My guess is that, for some reason, when glibc asks nscd to resolve a name, nscd goes ahead and also looks for a PTR record, which times out in Avahi. This is a bit weird, since I never asked for the reverse mapping and now I end up with an unresolved name, which could have been resolved easily.

I don’t think the mDNS RFC requires responding to PTR records, so I would say it is a bug either in nscd or in the mdns nss module?
