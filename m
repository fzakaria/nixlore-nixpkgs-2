From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Sat, 24 Jun 2023 09:54:58 +0000
Message-ID: <238407.rc1240672676@nixpkgs.nixlore.dev>
In-Reply-To: <238407.patch.850af444356b@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev> <238407.patch.850af444356b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#discussion_r1240672676
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -878,13 +878,17 @@ rec {
> [...]
>        allowSubstitutes = false;
>        phases = "unpackPhase patchPhase installPhase";
>        installPhase = "cp -R ./ $out";
> -    };
> +    }
> +    # Carry `meta` information from the underlying `src` if present.
> +    // (optionalAttrs (builtins.hasAttr "meta" src) src.meta)
> +    // (removeAttrs args [ "src" "name" "patches" "postPatch" ]);

Quick note: I'm not sure how often this is actually used, but if this discussion re license mapping takes a little longer, we may want to consider pushing this part of the change to master already, I can imagine that there are more places where this would fix an issue with missing licenses.
