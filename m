From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/postgresql: enrich ensure users and databases support
Date: Tue, 14 Nov 2023 02:16:42 +0000
Message-ID: <255961.c1809435670@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961#issuecomment-1809435670
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, It looks like this will a bit late for helping us adapt to postgres 15 for 23.11. For now, we'll deprecate `ensurePermissions` and instead advise for `ensureDBOwnership` + the occasional raw `postStart` script in the manual.

I would very much like to give a proper look at this approach for 24.05, especially also look at ways this could tie into system - wide approach towards state management and migrations. Also I'd like to look for a way to get the benefits of ensure-style options, while avoiding the pitfalls of [convergent configuration management](https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1806336858)

I wrote out my initial thoughts here: https://github.com/NixOS/nixpkgs/pull/267365
