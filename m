From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Thu, 17 Jun 2021 20:38:00 +0000
Message-ID: <116274.c863548196@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-863548196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think renaming coreutils to gnu-coreutils is a good idea.

Otherwise it is really hard to know where infinite recursions occur and which coreutils are required to bootstraping and cannot be uutils-coreutils. By renaming we avoid this and make clear this needs to be gnu-coreutils. I didn't test yet if this can be dropped entirely with pkgsUutils. If so we can drop it again.

> Would a bsdStdenv be acceptable, where the GNU coreutils are replaced with those from a BSD base system?

Simple question: yes. Maybe we should rename pkgsUutils to pkgsRustStdenv or something.

> What about a zshStdenv or a dashStdenv?

Very simple question: no because all .sh files in nixpkgs work with bash and are not tested with sh, dash, zsh or ksh. Most of the scripts will probably just work but not there will be exceptions.

> I'm worried about stdenv becoming very difficult to maintain if it has to end up full of hacks for every coreutils alternative or POSIX-ish shell implementation.

Right now if every bug is fixed I listed above we need exactly one patch for autoconf because it basically hardcodes which mkdir's accept -p. They only have a shabby mailing list so I didn't try to upstream that yet.
