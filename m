From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: 0b976c3 -> 4159c47f
Date: Tue, 22 Jun 2021 09:20:54 +0000
Message-ID: <127506.c865803252@nixpkgs.nixlore.dev>
In-Reply-To: <127506@nixpkgs.nixlore.dev>
References: <127506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127506#issuecomment-865803252
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change cargoSha256 and then I got
```
Validating consistency between /build/source//Cargo.lock and /build/neovide-unstable-2021-06-18-vendor.tar.gz/Cargo.lock
3,4d2
< version = 3
< 
1497a1496
>  "clap",

ERROR: cargoSha256 is out of date

Cargo.lock is not the same in neovide-unstable-2021-06-18-vendor.tar.gz

To fix the issue:
1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256:' value back into the cargoSha256 field
```
