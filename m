From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linux-wallpaperengine
Date: Wed, 27 Sep 2023 21:37:17 +0000
Message-ID: <237762.c1738111177@nixpkgs.nixlore.dev>
In-Reply-To: <237762@nixpkgs.nixlore.dev>
References: <237762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237762#issuecomment-1738111177
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this project should work with most Wayland-compositors and window-managers.

Sort of, it still runs under X fyi

> I tried to package it myself, but the "just compare with other packages" approach of the nixpkgs documentation was very confusing to me.

My rough process:
* check the repo of whatever you're packaging to see what language and tooling it uses
* read the nixpkgs manual for the language and tooling that you're building with
* find examples of other expressions in nixpkgs that use the same tooling to get an idea of the structure
* use something like `nix-init` to generate the boilerplate for the expression
* `nix-build`, get an error, use `nix-locate` to find the required dependency (repeat this step until there are no more build errors)
* submit PR
