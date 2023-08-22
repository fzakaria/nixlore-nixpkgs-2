From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Tue, 22 Aug 2023 14:55:40 +0000
Message-ID: <248777.c1688352597@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1688352597
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you suggest that the only secure way to add an environment variable for the interpreter is to add it to upstream glibc and make ensure that the upstream maintainer is aware of it in version bumping, like #248547 ?

I would agree with @amjoseph-nixpkgs analysis here, it seems saner to move it to a "non vanilla glibc" variant that can be used "exceptionally" rather than "default", or, this needs to be upstreamed or brought forward to glibc folks.

We do know some stuff, but we are not glibc developers, and if anything, we probably know how wicked those things can be.

Furthermore, I am not comfortable creating a precedent to accept this type of change in vanilla glibc.
I am more convinced by external approaches as https://github.com/Mic92/nix-ld and bringing them in a meaningful way to make them actually usable.
