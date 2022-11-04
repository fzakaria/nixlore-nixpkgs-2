From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipcalc: add patch to disable tests failing in Darwin sandbox
Date: Fri, 04 Nov 2022 13:58:18 +0000
Message-ID: <199120.c1303592413@nixpkgs.nixlore.dev>
In-Reply-To: <199120@nixpkgs.nixlore.dev>
References: <199120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199120#issuecomment-1303592413
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for this but we need some comments to go in with the `patches` part so explain why we are doing this. Is there an upstream issue we can track?

Thank you for the review, I appreciate it.

AFAICT these tests fail in sandbox only, simply because they access the network (which, as I understand, is not allowed in sandbox.

Quick reproduction on Darwin:

```
# fails to build
nix shell github:NixOS/nixpkgs#ipcalc --sandbox --command ipcalc --version

# runs ok
nix shell github:siriobalmelli-foss/nixpkgs/fix/ipcalc#ipcalc --sandbox --command ipcalc -6 -o localhost

# runs ok
nix shell github:NixOS/nixpkgs#ipcalc --no-sandbox --command ipcalc --version
```
