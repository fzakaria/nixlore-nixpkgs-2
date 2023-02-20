From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix eval` fails on a very simple example expression of the runCommand builder.
Date: Mon, 20 Feb 2023 18:26:35 +0000
Message-ID: <217340.c1437408482@nixpkgs.nixlore.dev>
In-Reply-To: <217340@nixpkgs.nixlore.dev>
References: <217340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217340#issuecomment-1437408482
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix eval` and `nix-instantiate --strict` will attempt to print the *entire* value, recursively, until nothing new to print is found. nixpkgs makes extensive use of laziness, in many cases producing expressions that will not eval properly if done strictly. in your case you can `nix eval --json` to get your set and the derivation it contains (though the path it gives you will not be built!), or use `nix build -f` to build your file (creating a `result` path).
