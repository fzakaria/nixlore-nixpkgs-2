From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea: unsafe path transition on first activation
Date: Wed, 11 Jan 2023 17:03:00 +0000
Message-ID: <210231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210231
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When first enabling the gitea service (with nothing else than `services.gitea.enable = true`, I get this error on activation:

```
setting up tmpfiles
Detected unsafe path transition /var/lib/gitea (owned by gitea) → /var/lib/gitea/data (owned by root) during canonicalization of /var/lib/gitea/data.
```

Afterwards `/var/lib/gitea/data` seems to be owned by gitea and I don't get any more errors.

Maybe we need a systemd-tmpfiles entry for `/var/lib/gitea/data`?

@srhb @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210231
