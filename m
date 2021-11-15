From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etc module: make `.text` and `.source` the same priority
Date: Mon, 15 Nov 2021 09:47:15 +0000
Message-ID: <145450.rc749156715@nixpkgs.nixlore.dev>
In-Reply-To: <145450.patch.0bef0c38f743@nixpkgs.nixlore.dev>
References: <145450@nixpkgs.nixlore.dev> <145450.patch.0bef0c38f743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145450#discussion_r749156715
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -956,6 +956,26 @@ rec {
> [...]
> +  */
> +  # TODO: make the module system error message include information about `opt` in
> +  # error messages about conflicts. E.g. introduce a variation of `mkOverride` which
> +  # adds extra location context to the definition object. This will allow context to be added
> +  # to all messages that report option locations "this value was derived from <full option name>
> +  # which was defined in <locations>". It can provide a trace of options that contributed
> +  # to definitions.
> +  mkDerivedConfig = opt: f:

You need to inherit this in `lib/default.nix` or this won't work
