From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Sun, 27 Feb 2022 22:21:33 +0000
Message-ID: <158605.rc815499990@nixpkgs.nixlore.dev>
In-Reply-To: <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.patch.f799a02bca5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r815499990
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.matrix-synapse;
> +  format = pkgs.formats.yaml {};
> +
> +  # remove null values from the final configuration
> +  finalSettings = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ null ])) cfg.settings;

* What's wrong with `v != null`? The `elem v [ null ]`-thing makes it harder to read IMHO.
* I don't think that `lib.converge` is needed here: if `filterAttrsRecursive` filters out all attributes of an attr-set (i.e. `filterAttrsRecursive cond { a = 1; b = 2; } -> {}`, the subsequent `filterAttrsRecursive` won't change anything since no new `null`s were introduced (AFAIU `converge` would make sense if we e.g. do `elem v [ null {} ]` to filter our newly empty attribute-sets from a previous `filterAttrsRecursive`. Not sure if it makes sense what I'm trying to say, does this sound reasonable? :)
