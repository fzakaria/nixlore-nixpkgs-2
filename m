From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix sha256 hash
Date: Sun, 27 Dec 2020 20:35:52 +0000
Message-ID: <107736.c751513101@nixpkgs.nixlore.dev>
In-Reply-To: <107736@nixpkgs.nixlore.dev>
References: <107736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107736#issuecomment-751513101
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store is not designed to modified outside of Nix tooling - doing so will corrupt the store causing weird, hard to debug issues. Use `nix-store --delete /path` instead. You may want to repair your store with `nix-store --verify --check-contents --repair` considering you have done operations outside of Nix tooling.

You can use `nix-prefetch-url` to prefetch GitHub repository if that may help debugging.

```sh
nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.zip
```

This provides `0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv` hash on my computer.

Also, something I find interesting is that /nix/store is in `/opt/facebook`. While alternate nix store locations should work, they are mostly untested, so this could cause issues, there is a possibility `fetchzip` incorrectly computes hash of nix store path (which would be a bug, but one that should be fixed in `fetchzip`).
