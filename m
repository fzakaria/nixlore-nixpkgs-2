From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 04 Apr 2023 14:14:14 +0000
Message-ID: <206949.c1496050504@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1496050504
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR should target staging.

This only adds new packages and all of them are minuscule. Hydra wont be blocked for long and we have the same situation in the common lisp ecosystem.

> My only concern is that importTOML will have worse performance characteristics than nix in terms of parsing or lazy evaluation.

Since TOML is an inheritly simpler format I would not be surprised if the TOML parsing is already faster than that of nix. Are there any ways we can measure the evaluation time of `importTOML` ?

Also a lot of these packages are broken since this imports the whole ecosystem. Some are broken because of missing native dependencies and for that, I already have a new PR lined up. But other needs to be marked broken especially with regard to the upcoming ZHF.
