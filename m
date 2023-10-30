From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Mon, 30 Oct 2023 11:09:14 +0000
Message-ID: <231513.c1784962351@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1784962351
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the solution need to be without any pnpm command execution? Basically rebuilding the node_modules folder in plain nix?

If upstream pnpm guarantees that not only their cache format but also cache generation is reproducible long-term then we could potentially use it

But right now we'll otherwise likely do what we do with npm and use our own tooling to generate the pnpm cache (_not_ the node_modules folder) and then let pnpm take care of the rest
