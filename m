From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --use-substitutes and flakes
Date: Thu, 09 Mar 2023 13:44:04 +0000
Message-ID: <220335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220335
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` says

```
       --use-substitutes
           When set, nixos-rebuild will add --use-substitutes to each invocation of
           nix-copy-closure. This will only affect the behavior of nixos-rebuild if
           --target-host or --build-host is also set. This is useful when the target-host
           connection to cache.nixos.org is faster than the connection between hosts.
```

but in flake mode, it uses `nix copy`, not `nix-copy-closure`, and the flag has no effect.

I guess this is technically as documented, but a bit surprising. Should it pass `-s` to `nix copy` as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220335
