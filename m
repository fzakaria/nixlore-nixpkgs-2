From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Thu, 30 Apr 2026 19:04:23 +0000
Message-ID: <210663.c4355419644@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-4355419644
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For using nom in `nixos-rebuild-ng`, [workarounds exist](https://discourse.nixos.org/t/how-to-make-nixos-rebuild-output-more-informative/25549), but I can't think of a way to use it in the json mode without modifying the `nixos-rebuild-ng` source code.

But the source code modification could be fairly trivial: wherever `nix build` would be called it would instead call `nom build` if avaliable (same with `nix-build` -> `nom-build`)

I understand that this would both (slightly) increase the code complexity of `nixos-rebuild-ng` and isn't a fantastic solution (better output would be ideally implemented in `nix` itself instead of with a wrapper) but it could still be worthwhile
