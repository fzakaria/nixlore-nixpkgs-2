From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 21:02:02 +0000
Message-ID: <156776.c1022598848@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1022598848
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So at this point I see
```
# head $(nix-build -E '((import ./. {}).openssl.override { withPerl = false; }).bin')/bin/c_rehash
#!/usr/bin/env perl
```
So there is no bug, other than the pesky assert (the `withPerl` option introduced in ef24a2815ed949c86110339e048cef2b33b84297 and immediately locked out for no apparent reason). We could just remove `disallowedReferences` and merge this to master.
