From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Thu, 21 Sep 2023 01:57:12 +0000
Message-ID: <253428.rc1332354953@nixpkgs.nixlore.dev>
In-Reply-To: <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1332354953
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -105,6 +106,19 @@ let
>      };
>      config.commmethod = mkDefault "v6tcpip";  # uses v4 or v6, based on dns lookup result
>      config.passwordaccess = if config.genPasswd then "generate" else "prompt";
> +    # XXX migration code for freeform settings, these can be removed after 23.11:
> +    options.warnings = optionsGlobal.warnings;
> +    options.assertions = optionsGlobal.assertions;

This won't be the only module where we want to rename options inside `attrsOf submodule`. So that we don't lose track of this need, could you create an issue and link to this PR as an example use case?
