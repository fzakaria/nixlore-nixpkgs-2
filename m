From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeBinaryWrapper fixes for Darwin
Date: Fri, 10 Dec 2021 18:50:47 +0000
Message-ID: <150079.c991213420@nixpkgs.nixlore.dev>
In-Reply-To: <150079@nixpkgs.nixlore.dev>
References: <150079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-991213420
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to find more complex derivations that depend on makewrapper working where i substitute the normal wrapper with the binary wrapper.

While doing that i discovered that `polkit` does not build, with the following error message:

```
==1657==ASan runtime does not come first in initial library list; you should either link runtime to your application or manually preload it with LD_PRELOAD.
```

that, together with the performance discussion convinces me towards dropping (at least the address) sanitizers.
