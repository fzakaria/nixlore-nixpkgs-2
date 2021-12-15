From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor creates invalid NIX_GHC_DOCDIR
Date: Wed, 15 Dec 2021 20:20:05 +0000
Message-ID: <150666.c995183223@nixpkgs.nixlore.dev>
In-Reply-To: <150666@nixpkgs.nixlore.dev>
References: <150666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150666#issuecomment-995183223
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn

Well, I started new Haskell project with template from here: https://github.com/utdemir/hs-nix-template, and it happened to generate default.nix which called `shellFor`. I did nix-env and it provided with cool environment -- hoogle, repl and other nice things. I wanted to read documentation of my dependencies, so I looked around with `env|grep -E 'GHC|NIX'` and discovered variable in question.

Actually, if you provide `withHoogle = true`, you will get documentation, but in another directory.
