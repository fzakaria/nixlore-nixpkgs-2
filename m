From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoneminder, nixos/zoneminder: 1.36.28 -> 1.36.31, fix issues relating to upgrade
Date: Sat, 07 Jan 2023 17:07:24 +0000
Message-ID: <199729.c1374541493@nixpkgs.nixlore.dev>
In-Reply-To: <199729@nixpkgs.nixlore.dev>
References: <199729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199729#issuecomment-1374541493
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the resulting binary seems to be missing a runpath for libmariadb?

```
$ ldd /nix/store/7404x3bgi3ig6vs8y06pmsgg6ph2cjjl-zoneminder-1.36.32/bin/zmc | grep 'not found'
        libmariadb.so.3 => not found
```

And this seems to happen when I upgrade my machine to 22.11. Looking into this issue...
