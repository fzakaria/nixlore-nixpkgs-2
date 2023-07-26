From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Wed, 26 Jul 2023 12:55:41 +0000
Message-ID: <245185.c1651751773@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1651751773
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to exclude "rework openssl's certificate bundle logic to work fundamentally differently on macOS" or "use Security.framework from cli tools on macOS" from the scope of this issue: Reducing the bug to be the smallest it can be, it would be that currently openssl looks in a default location that doesn't exist for several people (suspect it's those of us who delete or never set up the profile named "default").

Given that there seems to be some (reasonable!) reluctance to making openssl reference the cacert package directly for its hard-coded certificate bundle path, and that nix-darwin sets up a decent-enough `/etc/ssl/certs/ca-certificates.crt` (which can be managed via system config), I continue to think it's the best path forward to using the same path on both systems.
