From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Sat, 02 Apr 2022 07:36:49 +0000
Message-ID: <163374.c1086577365@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086577365
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Correct me if I'm wrong, but my understanding of https://github.com/NixOS/nix/pull/6296 is that it fixes *generating* the `env-manifest.nix`, but if I already have an `env-manifest.nix` (linked from `~/.nix-profile/manifest.nix`) with `<REPEAT>`s in it, there's no way to recover the data that got hidden with `<REPEAT>`s?

So anyone who used `nix-env` in the few weeks in which it was broken, now has to use `NIX_PATH="REPEAT=/dev/null" nix-env --upgrade`, with no other workaround?

~~**EDIT**: also, the workaround worked for me, and I updated over a week ago (`22.05pre362644.1ec61dd4167` to be exact) - I *believe* this means that I already have a fixed Nix, which is why the workaround worked, but there's no reason to keep this issue open unless some `<REPEAT>` special-casing when *reading* the manifest is added.~~

**EDIT2**: disregard above, that was quite far off from the right understanding, see https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086903595.
