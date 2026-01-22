From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Thu, 22 Jan 2026 23:07:10 +0000
Message-ID: <94937.c3787213053@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-3787213053
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since most reviewers don't want to remove `/usr/bin` and `/bin` from this path, and due to no reply from OP, I'm closing this PR to clean up the stdenv backlog.

@doronbehar, I did not realise a reply from me was required, because @shelvacu above already suggested a solution that satisfies both use cases -- do not remove `/usr/bin:/bin` but simply add `/nix/var/nix/profiles/default/bin`, as that is where previously missing standard commands would go using the install method recommended by the OS.

Why is that option not being considered? It creates no disadvantage for either NixOS proper or other distros using nixpkgs, and fixes the default-path situations for those of us who need to build a POSIX-compliant system.

Please reopen.
