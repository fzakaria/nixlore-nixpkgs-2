From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] s2n-tls: split dev output to reduce Nix closure
Date: Tue, 01 Jun 2021 15:28:29 +0000
Message-ID: <125240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125240
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/120948

Before:

```
$ du -shc $(nix-store -qR $(nix-build -A nixUnstable)) | tail -n1
141M	total
```

After:

```
$ du -shc $(nix-store -qR $(nix-build -A nixUnstable)) | tail -n1
81M	total
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125240
base-commit: 1f5ad3812f6799a2ac0f5dafe7d42c6114929c82
