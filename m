From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Wed, 26 Jul 2023 12:03:55 +0000
Message-ID: <239722.c1651672626@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1651672626
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with your point, however usually the more specific method with the more specific name is expected to have better performance.

I have the opposite expectation, so I guess we better make it explicit then; both `Eq` and `Ord` signifiers.
I'd expect the best function to have the short name, not necessarily the most general one.

> falls back to the other as soon as it encounters non-comparable data

Not sure what type would actually need `==` instead of `<`. Perhaps functions, but comparing structures with functions should be avoided because of a bad legacy behavior. (And the theoretical argument about function comparison also applies)
I expect the `Eq` case to be very rare.
