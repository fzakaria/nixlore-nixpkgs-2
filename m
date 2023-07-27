From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tailscale 1.46.0 fails on arm64 with page size != 4k
Date: Thu, 27 Jul 2023 18:38:48 +0000
Message-ID: <245769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245769
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

tailscaled crashes with:

```
panic: Only 4K page size is supported on arm64!
```

See "additional notes" regarding upstream yank.

Workaround, revert to 1.44.0:

```
  services.tailscale.enable = true;
  services.tailscale.package = let
    old = import(fetchTarball("https://github.com/NixOS/nixpkgs/archive/a695c109a2c.tar.gz")) {};
  in
    old.tailscale;
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install tailscale 1.46 derivation on linux arm64 with e.g 16k page (typically, apple silicon)
2. start tailscaled
3. witness panic

### Expected behavior

no crash!

### Screenshots

n/a

### Additional context

[Tailscale 1.46.0 has been yanked. Fix inbound for 1.46.1.](https://github.com/tailscale/tailscale/issues/8658#issuecomment-1644967537)

### Notify maintainers

@leftl (who did the update in https://github.com/NixOS/nixpkgs/commit/1397d49173a60f25fa7bb6376c97a0f76cce4c8b)

### Metadata

n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245769
