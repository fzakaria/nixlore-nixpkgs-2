From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarify: systemd.services.<name>.environment values contains specifiers
Date: Thu, 28 Sep 2023 11:11:04 +0000
Message-ID: <257554.c1738944322@nixpkgs.nixlore.dev>
In-Reply-To: <257554@nixpkgs.nixlore.dev>
References: <257554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257554#issuecomment-1738944322
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies to pretty much all fields inside the unit, not just `scriptArgs` and `environment`.

The man page says:

> In the unit file itself, the instance parameter may be referred to using "%i" and other specifiers, see below.

> The following specifiers are interpreted in the Install section: %a, %b, %B, %g, %G, %H, %i, %j, %l, %m, %n, %N, %o, %p, %u, %U, %v, %w, %W, %%. For their meaning see the next section.

and then:

> Many settings resolve specifiers which may be used to write generic unit files referring to […]

systemd itself doesn't specify with directives accept specifiers, so I'd be hesitant adding it to every field where we know it does.

I'd prefer pushing the mention of specifiers up (to `systemd.services`).
