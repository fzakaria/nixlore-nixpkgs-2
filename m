From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix flake check fails when pkgs.pre-commit is a dependency
Date: Fri, 27 May 2022 17:15:45 +0000
Message-ID: <174847.c1139823550@nixpkgs.nixlore.dev>
In-Reply-To: <174847@nixpkgs.nixlore.dev>
References: <174847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174847#issuecomment-1139823550
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the flake is consumed by third parties, so disabling `i686-linux` across the whole flake isn't feasible. I'm using `pre-commit` in my local environment when developing the flake (it's not actually a direct dependency of the flake). 

The second method is what I've been looking at, but it's not actually the tests that are failing, Nix never even gets to the tests defined in `checks` because it fails before that happens. I need a way to conditionally disable `nix flake check` from trying to evaluate `i686-linux`. Given my limitation of not wanting to affect downstream consumers, it feels like I'm in a bit of a pickle.
