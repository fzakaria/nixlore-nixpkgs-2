From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 22:24:18 +0000
Message-ID: <146406.c972153459@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-972153459
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, ok, the `GETAI` request is handled by the `addhstaiX` function in nscd, and this function will call `getcanonname_r` to get the canonical name whether it was requested or not (i.e. regardless of `AI_CANONNAME` in the original call to `getaddrinfo`).

I suspect, if I report a bug against glibc, their response will be that nscd is just a cache. glibc does the right thing by giving up on waiting for it and going ahead and resolving the stuff itself – and the fact that on NixOS the NSS configuration does not match for ordinary binaries and nscd is no their problem :(.
