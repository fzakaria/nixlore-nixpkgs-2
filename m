From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Occasionally, buildNpmPackage fails to download node_modules
Date: Thu, 28 Sep 2023 09:29:51 +0000
Message-ID: <257805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257805
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Sometimes, I get network related errors when I try to produce a `buildNpmPackage`. Here's an example:

```
node_modules/@jridgewell/gen-mapping
node_modules/@xtuc/long
node_modules/@xtuc/ieee754
node_modules/accepts
node_modules/astral-regex
node_modules/basic-auth
node_modules/bl
node_modules/brace-expansion
node_modules/decompress-tar/node_modules/bl
Error: unknown error
Caused by:
    [55] Failed sending data to the peer
```

From this ofborg attempt: https://logs.ofborg.org/?key=nixos/nixpkgs.257662&attempt_id=77d3e9d9-ef98-4308-b021-afff5f6c0015

I cannot reproduce this easily, and sometimes after a retry it works, so that's all the information I have to give.

https://github.com/NixOS/nixpkgs/pull/238452 and https://github.com/NixOS/nixpkgs/issues/225586 might be related?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257805
