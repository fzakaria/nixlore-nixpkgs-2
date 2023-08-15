From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mailmanPackages: update
Date: Tue, 15 Aug 2023 10:46:54 +0000
Message-ID: <248713.c1678742016@nixpkgs.nixlore.dev>
In-Reply-To: <248713@nixpkgs.nixlore.dev>
References: <248713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248713#issuecomment-1678742016
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I actually think it's better to keep the `python.nix` because I'd expect that we'll need this kind of setup in the future again and I don't really want to change this back and forth whenever we need to override dependencies. However, when not using it, people will probably make the mistake of forgetting `self =` again and then will be confused why their overrides suddenly stop working. IMHO the correct fix would be to implement overlays on the python package-set, then we can remove the `overlay` argument.

Until then, this is IMHO a good way to provide a stable API to always override dependencies of mailman.

Good catch with alembic btw, I removed that one entirely.
