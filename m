From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 08:04:28 +0000
Message-ID: <195271.rc991008604@nixpkgs.nixlore.dev>
In-Reply-To: <195271.r1135615635@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev> <195271.r1135615635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#discussion_r991008604
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/supported-hashes.py b/nixos/modules/config/supported-hashes.py
> @@ -0,0 +1,60 @@
> +#!/usr/bin/env python3

This script could be simpler with a `bash` script using regex. It can also avoid pulling `python` dependency to the activation script.
```bash
users=()
while IFS=: read -r user hash tail; do
    if [[ "$hash" != '!' && ! "$hash" =~ ^\$(y|gy|7|2b|2y|2a|6)\$ ]]; then
        users+=("$user")
    fi
done </etc/shadow
```
