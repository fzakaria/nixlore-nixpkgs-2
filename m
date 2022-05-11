From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeBinaryWrapper: breaks downstream derivations which edit wrappers
Date: Wed, 11 May 2022 19:03:05 +0000
Message-ID: <172592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172592
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At least one derivation exists which copies and then edits a wrapper. This no longer works with makeBinaryWrapper.

https://github.com/LavaDesu/powercord-overlay/blob/61458f8d09b977fe4347ef68c1a29b4ac4ae3baf/drvs/discord.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the linked derivation

### Expected behavior
Succeeds

### Actual behavior
substituteInPlace fails with:

```
error: builder for '/nix/store/hhifdwfj3265yq6kgk27dlp4v0i1rvv4-discord-plugged.drv' failed with exit code 1;
       last 1 log lines:
       > consumeEntire(): ERROR: Input null bytes, won't process
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172592
