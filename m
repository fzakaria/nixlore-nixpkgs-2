From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Mon, 30 Oct 2023 11:23:39 +0000
Message-ID: <231513.c1784983476@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1784983476
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by cache? pnpm has a global store with all packages. [pnpm2nix fetches](https://github.com/nzbr/pnpm2nix-nzbr/blob/main/lockfile.nix#L53-L64) all packages mentioned in pnpm-lock.yaml and creates a corresponding entry on /nix/store for every package. After that, another entry in /nix/store is created, which represents the store. The store is generated using [pnpm store add](https://github.com/nzbr/pnpm2nix-nzbr/blob/main/derivation.nix#L102). After that, [pnpm install](https://github.com/nzbr/pnpm2nix-nzbr/blob/main/derivation.nix#L141) is used to generate a node_modules folder using the [generated store](https://github.com/nzbr/pnpm2nix-nzbr/blob/main/derivation.nix#L126-L139).
