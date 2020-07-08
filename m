From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] chore: modernize PR template
Date: Wed, 08 Jul 2020 00:41:47 +0000
Message-ID: <92612.rc451219197@nixpkgs.nixlore.dev>
In-Reply-To: <92612.rc451195291@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev> <92612.rc451195291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612#discussion_r451219197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,16 +17,30 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
> [...]
> -- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> -- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
> -- [ ] Tested execution of all binary files (usually in `./result/bin/`)
> -- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
> -- [ ] Ensured that relevant documentation is up to date
> +   - [ ] other Linux (Ubuntu, Archlinux, Alpine, etc.).
> +
> +- [ ] If available: tested via one or more NixOS test(s) `GITHUB_TOKEN=<YOUR_TOKEN> nixpkgs-review pr -p nixosTests.<test> <package> <pr-number>` (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)

Maybe we could add a comment like “look for `passthru.tests` within the package expression” or “try running `nix-build -A <package>.tests`”. Or just ignore it for now, since ofborg will already run `passthru.tests` so there is not much need to run them locally. I guess that is fine, no need to ask reviewers to do what machines can.
