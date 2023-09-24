From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 24 Sep 2023 18:48:00 +0000
Message-ID: <216245.c1732642459@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1732642459
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any possible way of giving an option to configure the build process of opencv or any other possible way of building the package without it crashing the system?

Add (more) swap.

```
$ (umask 077; sudo fallocate -l 32G /var/swapfile)
$ sudo mkswap /var/swapfile
$ sudo swapon /var/swapfile
```

You can also set this up in configuration.nix, but for one-off stuff this should suffice.
