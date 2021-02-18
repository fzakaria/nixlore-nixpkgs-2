From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth module failing - Missing argument for -f
Date: Thu, 18 Feb 2021 19:16:49 +0000
Message-ID: <113628.c781575446@nixpkgs.nixlore.dev>
In-Reply-To: <113628@nixpkgs.nixlore.dev>
References: <113628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113628#issuecomment-781575446
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in #113600, should be making the rounds to the nixos-unstable* channels soon.

Problem was that arguments to the systemd service were
```
[ "-f /etc/bluetooth/main.conf" ]
```
instead of
```
[ "-f" "/etc/bluetooth/main.conf" ]
```
so the space in the first list was being escaped.
