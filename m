From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome settings should have a schema_version
Date: Mon, 06 Jun 2022 20:31:13 +0000
Message-ID: <173938.c1147892707@nixpkgs.nixlore.dev>
In-Reply-To: <173938@nixpkgs.nixlore.dev>
References: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1147892707
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickhull 
>  But this would break those who don't have it set yet have a working schema right now. In this case, it would probably break less people to default to schema_version = X,

The more I think about it the more I like this approach. At the moment, we're implicitly defaulting to `schema_version = 0` (as apparent by the `checkPhase` steps). So defaulting to this and then issuing a warning if it's unset would not break any existing setup while making it obvious *why* newer options may fail (as shown by @mario-kr ).

Alternatively, we could throw an error if it's unset. In there, we could state that `schema_version = 0` is sufficient if no newer options are used, but we'd recommend to use a newer one. Explicitly checking and maintaining the `schema_version` default (to keep it at the newest one) might be too much of a maintenance burden.
