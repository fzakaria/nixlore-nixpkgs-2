From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Mon, 21 Jun 2021 11:03:41 +0000
Message-ID: <124372.c864942581@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-864942581
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I had the following in nix.conf:

```
sandbox-paths = /etc/nix/netrc
```

Because I need to be able to build private packages and access private URLs.

```
sudo nixos-rebuild --flake . switch --show-trace --option extra-sandbox-paths "/bin/sh=$(readlink -f $(which bash))"
```
did indeed work.

How can such a problem be prevented in the future?
