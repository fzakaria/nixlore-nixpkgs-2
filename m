From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sun, 03 Sep 2023 18:37:24 +0000
Message-ID: <247245.c1704371389@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1704371389
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This revert did break musl build for me, I see this.

I'm getting this error when building pydantic with crosssystem set to musl, and arrived to this PR by bisecting:
```
┃ error: output '/nix/store/bi0795dnsdbib2jqpc9hx16mn68sny36-python3.11-pydantic-1.10.12-x86_64-unknown-linux-musl' is not allowed to refer to the following paths:
┃          /nix/store/b5w9gndxsm7gakddgl6f2ma6lk8x8ivf-python3-3.11.4
```
