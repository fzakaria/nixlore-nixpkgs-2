From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Tue, 03 May 2022 20:27:28 +0000
Message-ID: <161156.c1116565758@nixpkgs.nixlore.dev>
In-Reply-To: <161156@nixpkgs.nixlore.dev>
References: <161156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156#issuecomment-1116565758
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the result is that you end up with blank configs now rather than pc?

@Mindavi, it appears that you are asking about @Ericson2314's recommended change here: https://github.com/NixOS/nixpkgs/pull/161156#issuecomment-1060040343

This file (`lib/systems/platforms.nix`) is responsible for supplying just these three attributes: `linux-kernel`, `gcc`, and `rustc`.

Technically you'll get a `null` for these three attributes.  However it is definitely safe to assume that code using these attributes is prepared to deal with `gcc` and `rustc` not being defined, because many of the working entries in this file don't define it.

Regarding `linux-kernel` the situation is less certain, but some code (`lib/systems/default.nix` for example) is already designed to deal with that attribute being missing.
