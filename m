From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: only include binaries meant for public use (exclude demos)
Date: Sat, 15 Oct 2022 12:42:41 +0000
Message-ID: <195464.rc996301586@nixpkgs.nixlore.dev>
In-Reply-To: <195464.patch.fac8273a4a29@nixpkgs.nixlore.dev>
References: <195464@nixpkgs.nixlore.dev> <195464.patch.fac8273a4a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195464#discussion_r996301586
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -14,6 +14,27 @@ buildGoModule rec {
> [...]
> +    "cmd/create-account"
> +    "cmd/generate-config"
> +    "cmd/generate-keys"
> +    "cmd/resolve-state"
> +    ## seems to be a debugging tool, do we need this?
> +    # "cmd/furl"
> +    ## an internal tool
> +    # "cmd/dendrite-upgrade-tests"

This is a tool for verifying that dendrite can upgrade from one version to another, and is used in Dendrite's CI infrastructure (https://github.com/matrix-org/dendrite/pull/1901).

Shouldn't be relevant unless you're a Dendrite dev.
