From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Tue, 12 Apr 2022 11:43:57 +0000
Message-ID: <168327.c1096617976@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1096617976
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, people should be careful with that, there's no convention that prevents people from using `__` on their own and thus we'd potentially break existing Nix code.

Second, *if* the new magic attribute affects pretty logic, you'd have to touch `lib.generators.toPretty` already, so I don't see that much of an issue here.

However don't get me wrong, I understand your point! I'll file a PR with my change anyways as an alternative, but it'd be understandable from my PoV if your's gets merged in favor of mine :) 

Another option is btw to special-case each `__` attribute, but I think that would cause too much confusion since e.g. stdenv also uses these attributes on derivations.
