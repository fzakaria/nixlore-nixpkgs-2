From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.fwupd: add remote list option
Date: Fri, 30 Sep 2022 12:50:32 +0000
Message-ID: <193694.rc984558913@nixpkgs.nixlore.dev>
In-Reply-To: <193694.rc984549141@nixpkgs.nixlore.dev>
References: <193694@nixpkgs.nixlore.dev> <193694.rc984549141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193694#discussion_r984558913
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -33,18 +33,26 @@ let
> [...]
> +    {}
> +    cfg.extraRemotes
> +  ) // (
> +    # We cannot include the file in $out and rely on filesInstalledToEtc
> +    # to install it because it would create a cyclic dependency between
> +    # the outputs. We also need to enable the remote,
> +    # which should not be done by default.
> +    mkIf cfg.enableTestRemote (enableRemote cfg.package.installedTests "fwupd-tests")

well, we get that remote from a different package, so I don't see any non-painful ways of doing that.

we might probably expose remotes as passthru-s on fwupd, but should we now?
