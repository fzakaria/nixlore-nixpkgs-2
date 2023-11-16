From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Thu, 16 Nov 2023 19:11:55 +0000
Message-ID: <254405.rc1396212029@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1343227045@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1343227045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1396212029
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,135 @@ in
> [...]
> +        defaultText = "config.nixpkgs.flake.source != null";
> +
> +        description = mdDoc ''
> +          Whether to pin nixpkgs in the system-wide flake registry (`/etc/nix/registry.json`) to the
> +          version of nixpkgs that the NixOS system has been built with.
> +
> +          This also sets a default to disable the global (online) flake registry due to
> +          <https://github.com/NixOS/nix/issues/9087>.

I don't want to try getting anything into Nix after a one line change to fix nix-shell in shebangs by a former coworker continues to sit unreviewed for going on two years now, in spite of repeated prodding for reviews including by back channels.

I understand the Nix team has been improving things, and I think more prompt reviews generally happen now but I'm still not interested.

I can remove the workaround because the bug isn't that bad.
