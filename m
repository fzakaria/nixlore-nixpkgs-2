From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.iproute2mac: update to 1.3.0
Date: Mon, 11 Jan 2021 09:21:29 +0000
Message-ID: <109003.c757782436@nixpkgs.nixlore.dev>
In-Reply-To: <109003@nixpkgs.nixlore.dev>
References: <109003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109003#issuecomment-757782436
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: derivation '/nix/store/4a20gq8x0ykmrvymymqkr85kdmp42njf-iproute2mac-1.3.0.drv' requested impure path '/usr/bin/sudo', but it was not in allowed-impure-host-deps
> ```

`sudo` is broken on darwin. In fact, it can be built, but failed to run because
```
❯ ./result/sbin/sudo
sudo: ./result/sbin/sudo must be owned by uid 0 and have the setuid bit set
```

So it seems we have to use the system-shipped impure one. Should we add it to `allowed-impure-host-deps`?
