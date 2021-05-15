From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Set_resolveconf_to_localhost_only_when_the_user?= =?utf-8?q?_does_not_specify_any_=E2=80=A6?=
Date: Sat, 15 May 2021 13:35:23 +0000
Message-ID: <122843.c841660074@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843#issuecomment-841660074
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I'm trying to solve is this one.

I have static configured networking, so I've set `networking.nameservers` to my upstream servers.

I also run a Bind named service as master for a few domains. As that thing manages the private keys for DNSSEC, I don't want it to do client resolving.

However, without my proposed patch, enabling Bind will override my _explicit defined_ name server configuration and set 127.0.0.1. That's what I mean with principle of least surprise: an explicit configuration should not be ignored by a default setting.

As there is no documentation in either `networking.nameservers`, nor at `bind`, `unbound` and `dnsmasq` that it sets the resolver config, it is hard for a Nixos user to discover this behaviour. Only by reading the module source of Bind, I learned about the existence of `useLocalResolver`.

I hope this clears things up.
