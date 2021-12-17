From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/lib.nixosSystem: add `_file`-keys for error-location if needed
Date: Fri, 17 Dec 2021 10:54:48 +0000
Message-ID: <129924.c996625977@nixpkgs.nixlore.dev>
In-Reply-To: <129924@nixpkgs.nixlore.dev>
References: <129924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129924#issuecomment-996625977
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I'm asking is that I'm working on a PR to move much of the logic of `lib.nixosSystem` out of `flake.nix`, so if it can be done for this it's good news.

I didn't run into the overall problem, but it's easy to imagine a situation where it would arise: basically any time `eval-config.nix` is invoked directly with inline modules that have errors in them.

Now I'm actually wondering if this could be moved directly to `lib.evalModules`... I think falling back to `unsafeGetAttrPos` for inline modules makes sense for any use of the module system. EDIT: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-996692578
