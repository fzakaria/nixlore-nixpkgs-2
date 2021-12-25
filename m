From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: optimize byName
Date: Sat, 25 Dec 2021 00:31:01 +0000
Message-ID: <152046.r839997222@nixpkgs.nixlore.dev>
In-Reply-To: <152046@nixpkgs.nixlore.dev>
References: <152046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152046#pullrequestreview-839997222
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the evaluation report (see commit status), envs, calls and values are up.

You could probably reduce envs and calls by specializing as suggested, then inlining `zipAttrsWith` to see if it's doing things you don't need it to.

I don't understand why values are up. What do you think?

If you don't want to delve deeper, I'll accept that, but it's probably worth doing, if you haven't already done so.

Is `nix-instantiate -A nixosTests.acme` unchanged? (as an example)
