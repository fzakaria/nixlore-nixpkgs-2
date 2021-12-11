From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Sat, 11 Dec 2021 18:00:14 +0000
Message-ID: <147077.rc767178266@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r767178266
X-GitHub-Login: roberth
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

Won't manage a full review today, but I did notice that you could rearrange the `go` params to support currying here, which the evaluator will like (even if it's minor).
