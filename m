From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Wed, 04 Aug 2021 13:21:15 +0000
Message-ID: <132646.c892653354@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-892653354
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting `/etc/nsswitch.conf` should contain:

without resolved:
```
hosts:     mymachines files myhostname dns
```

with resolved:
```
hosts:     mymachines resolve [!UNAVAIL=return] files myhostname dns
```

This suggests something inside the `resolve` module resolves things differently.

What does `hostname --fqdn` do under the hood?
