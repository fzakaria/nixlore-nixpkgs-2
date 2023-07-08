From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Sat, 08 Jul 2023 13:09:50 +0000
Message-ID: <241481.c1627259459@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1627259459
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you referring to this?

Yes, exactly.

> If it's not a true option, it's not guaranteed to exist, and `mkRenamedOptionModule` wouldn't be designed to deal with such a situation.

I mean if a normal option gets renamed, the old option also no longer exists, right? So how would this situation be different? Shouldn't this be what `mkRenamedOptionModule` is supposed to do?

So is the problem here that the option is a child of `settings`, which is a submodule?

If all else fails, I can just write an assertion but I'd prefer a nicer solution as I can imagine that this situation is not exclusive to the Kubo module. `mkRemovedSettingModule` would be better than manually writing an assertion though I would prefer just altering the existing `mkRenamedOptionModule` and `mkRemovedOptionModule` implementations to handle this case properly if possible.
