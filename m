From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python application spends 5s on importing modules: it doesn't attempt to load pyc files
Date: Fri, 30 Jul 2021 07:17:49 +0000
Message-ID: <132023.c889685658@nixpkgs.nixlore.dev>
In-Reply-To: <132023@nixpkgs.nixlore.dev>
References: <132023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132023#issuecomment-889685658
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/120858, numberstation loads in ~4s, of which ~2.5s is import times: https://paste.ubuntu.com/p/4GpGf7Wj49/

```
$ cat importtime2.log  | awk '{print $3}' | grep -E '^[0-9]+$' | awk '{sum += $1} END {print sum }'
2551177
```

This is a good speed up: 5.2s on importing to 2.5s on importing.
