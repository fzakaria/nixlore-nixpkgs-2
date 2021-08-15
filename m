From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 15 Aug 2021 22:28:04 +0000
Message-ID: <133984.c899118723@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-899118723
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the restrictions allow the pre-start services to write to `/var/lib/sourcehut/*srht/*.oauth`?

@tomberek, AFAICS `metasrht-api` is the only service using those `*.oauth` files, owned by `metasrht`, so I don't see a problem here.
Thinking about it, I don't see the need for such caching, avoiding a few `psql` runs in `preStart=` is not worth the added complexity IMHO. I've removed the code for these `*.oauth` files.
I'm also making the `psql` command to use `connexion-string` so it will also work with a remote `postgresql`.
