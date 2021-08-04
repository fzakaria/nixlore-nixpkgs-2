From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Wed, 04 Aug 2021 14:01:13 +0000
Message-ID: <132646.c892684276@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-892684276
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> This suggests something inside the resolve module resolves things differently.

> Yes, systemd doesn't know about the domain name, only the hostname. IIRC it should work with this:

```
hosts:     mymachines files resolve [!UNAVAIL=return] myhostname dns
```

We shouldn't be deviating from what upstream recommends. There's a lot of reasons on why NSS modules are configured in the order they are (see upstream docs on it).

`/etc/hosts` is meant to be the place for overrides for `myhostname` - which is why `files` comes before `myhostname` (and `resolve` internally uses the same order).

Maybe we populate our `/etc/hosts` file wrongly, or maybe use another `hostname` implementation (both proposed in https://github.com/NixOS/nixpkgs/pull/119236). Maybe `myhostname` would do the right thing out of the box, but we have something misleading in `/etc/hosts`?
