From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: build pbkdf2-sha512 binary in its own derivation
Date: Wed, 08 Feb 2023 04:36:53 +0000
Message-ID: <215243.c1421989581@nixpkgs.nixlore.dev>
In-Reply-To: <215243@nixpkgs.nixlore.dev>
References: <215243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215243#issuecomment-1421989581
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or just use bash?
```bash
#!/usr/bin/env bash

pbkdf2-sha512 () {
  local keylen="$1"
  local iter="$2"
  local salt="$3"
  read -r pass
  openssl kdf -binary -keylen "$keylen" -kdfopt "iter:$iter" -kdfopt digest:SHA512 -kdfopt "pass:$pass" -kdfopt "hexsalt:$salt" PBKDF2
}

pbkdf2-sha512 "$@"
```
