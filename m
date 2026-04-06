From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 11:28:00 +0000
Message-ID: <181866.rc3039203320@nixpkgs.nixlore.dev>
In-Reply-To: <181866.r4061707857@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.r4061707857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039203320
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6217,8 +6217,52 @@ with pkgs;
> [...]
> +
> +  bulletml = callPackage ../development/libraries/bulletml { };
> +
> +  bwidget = callPackage ../development/libraries/bwidget { };
> +
> +  bzrtp = callPackage ../development/libraries/bzrtp { };
> +
> +  c-ares = callPackage ../development/libraries/c-ares { };

This PR is described as adding `xu4`, but it also introduces a large set of unrelated top-level package entries (e.g., `botan2`, `bosh-cli`, `c-ares`, etc.). This increases review/merge risk and may unintentionally override existing definitions. Suggestion (mandatory): remove/revert these unrelated `all-packages.nix` changes and keep the PR focused on `xu4` (and its new dependency), or update the PR description to justify why these entries must change here.
