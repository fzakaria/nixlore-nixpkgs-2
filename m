From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.fwupd: add remote list option
Date: Fri, 30 Sep 2022 12:39:03 +0000
Message-ID: <193694.rc984549141@nixpkgs.nixlore.dev>
In-Reply-To: <193694.patch.e03e61f62e69@nixpkgs.nixlore.dev>
References: <193694@nixpkgs.nixlore.dev> <193694.patch.e03e61f62e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193694#discussion_r984549141
X-GitHub-Login: jtojnar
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

Actually, maybe we should just drop the `enableTestRemote` option and use `extraRemotes` with this comment in the installed tests.
