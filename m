From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Wed, 21 Dec 2022 22:10:57 +0000
Message-ID: <206949.c1362168960@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1362168960
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the reason for that is, that "it is opaque". We are essentially just executing some coding and observing what has come back. We cannot tell from the outside what connections it will make and what resources it fetches. It may even fetch the eggs via plain http or that unencrypted git protocol and would therefore be susceptible to MitM. Even if it uses https now, they could change that at any time. This could also cause some problems for places where there are stricter firewall rules that only allow https for example.

Since it is a fixed-output derivation, it also can escape the sandbox to do its job and I know that there is slow work being done in preventing this sandbox escape path. Of course `fetchzip` is also a FOD and I don't know how that will be affected.

Also the ability to enumerate all urls that a given subset of nixpkgs depends on allows external tools to archive them via their own tooling. This is what Software Heritage does for example https://www.tweag.io/blog/2020-06-18-software-heritage/ .

So it is essentially the philosophy imperative vs. declarative.
