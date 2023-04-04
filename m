From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 20:42:14 +0000
Message-ID: <221108.c1496580126@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1496580126
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, sorry everyone, I didn't see that the global `allow-query` is being set in the module too 🤦 This makes total sense.

And then, from the help text of the `cachenetworks` option:

```
What networks are allowed to use us as a resolver.  Note
that this is for recursive queries -- all networks are
allowed to query zones configured with the `zones` option.
It is recommended that you limit cacheNetworks to avoid your
server being used for DNS amplification attacks.
```

it sounds like there is some BIND subtlety here (I am not a BIND expert whatsoever). Are recursive queries allowed according to the global definition of `allow-query`, but per-zone queries limited separately, to the zone scope's definition?

In that case, I expect this text needs to be reworked, also, right?
