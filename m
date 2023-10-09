From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Mon, 09 Oct 2023 20:31:51 +0000
Message-ID: <259549.c1753752573@nixpkgs.nixlore.dev>
In-Reply-To: <259549@nixpkgs.nixlore.dev>
References: <259549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259549#issuecomment-1753752573
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this doesn't sound like a great solution to me, it's a step back from RFC 42. This reminds me of the recent problems with `rust-motd` also making its behavior dependent on attribute order, see [here](https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1333817880). Ultimately I think that's a problem of the underlying program and should be reported upstream. Upstream could probably fix this with a simple `sort` on the sections before reading them.

I think the best workaround here would be to introduce an option to allow the sections in `generators.toINI` to be sorted with a function:

```nix
generators.toINI {
  orderBy = a: b: elem a (splitString "+" b);
}
```

We do the sorting for upstream that way, but the user interface wouldn't have to change at all.

Let me know if I got something wrong though, I didn't look at it in super close detail. But if this could work I'd appreciate somebody working towards this solution instead. It's also nice because it's re-usable for other modules.
