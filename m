From: "heinic" <heinic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5.realms.<realm>.kdc should allow multiple hosts
Date: Sun, 07 Jun 2020 12:27:55 +0000
Message-ID: <89626.c640211099@nixpkgs.nixlore.dev>
In-Reply-To: <89626@nixpkgs.nixlore.dev>
References: <89626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89626#issuecomment-640211099
X-GitHub-Login: heinic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this recently as well. #30014 claims that it's possible. But as far as I can tell, that's only when you pass the configuration as a list of strings.

The module actually contains some code to accept lists. It looks like it should produce values seperated by whitespace, but it there are only a couple options in `krb.conf` that would accept this format (not including `kdc`). However, because it is passing attrs as the last parameter to `concatMapStringsSep` instead of a list, it will always fail to evaluate.
https://github.com/NixOS/nixpkgs/blob/adc908a87371e9567950afb0ea55b929b870823c/nixos/modules/config/krb5/default.nix#L52-L53
