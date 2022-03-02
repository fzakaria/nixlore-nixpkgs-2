From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 02 Mar 2022 20:21:26 +0000
Message-ID: <147077.rc818070664@nixpkgs.nixlore.dev>
In-Reply-To: <147077.rc767178266@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.rc767178266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r818070664
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -78,6 +78,87 @@ rec {
> [...]
> +            # Return the input if we don't have any nested modifications
> +            input
> +          else
> +            # Otherwise, map over the attribute set and apply modifications for
> +            # each of them
> +            if isAttrs input then
> +              input //
> +              mapAttrs (name: value: go (prefixLength + 1) value (input.${name} or {})) nested

Applied this
