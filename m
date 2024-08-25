From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sun, 25 Aug 2024 12:33:22 +0000
Message-ID: <254405.c2308815523@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-2308815523
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate this effort, but as long as nix allows pointing inputs to the local registry, this change practically seems to do more harm than good.

I think we should consider at least turning the `setFlakeRegistry` off by default and add a big fat warning to the docs about the consequences this can have on flake.lock updates.

I ended up publishing broken flakes for some time now without noticing and I'm probably not the only one.

Implementing a performance improvement (less networking/fetching) with the cost of introducing breakages in the wild doesn't seem to be a tradeoff worthwhile to me.

I understand that there are opinions on how flake inputs should never point to the (local) registry, and I'm not opposed to that.
But still, many people don't know that and the tooling doesn't prevent or warn about it.
At the same time the breakages introduced here are not obvious at all, and only detected after the flake gets published and re-used by another person.

It would be much better if nix itself is fixed first, in order to not allow local registry flake inputs or warn about using them, before breaking many peoples setups by such change.

An alternative approach could be to point the registry override to `github:nixos/nixpkgs/${inputs.nixpkgs.rev}`.
This will lead to a permanently cached nixpkgs as well without breaking lock file updates.
