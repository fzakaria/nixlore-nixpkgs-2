From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: Use OpenSSL 1.0.2 (incompatible with OpenSSL 1.1)
Date: Wed, 05 Aug 2020 23:18:16 +0000
Message-ID: <89533.c669593293@nixpkgs.nixlore.dev>
In-Reply-To: <89533@nixpkgs.nixlore.dev>
References: <89533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89533#issuecomment-669593293
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package should perhaps be marked as broken until the compatibility issue with OpenSSL 1.1 is fixed upstream.

In the meantime, users can still use the program by running something like:
```
NIXPKGS_ALLOW_BROKEN=1 \
NIXPKGs_ALLOW_INSECURE=1 \
nix-shell -p 'pgloader.override { openssl = openssl_1_0_2; }'
```
