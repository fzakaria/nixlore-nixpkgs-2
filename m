From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Thu, 03 Nov 2022 10:26:03 +0000
Message-ID: <199150.rc1012722689@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1012722689
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -60,6 +48,26 @@ let
>    # Get a submodule without any embedded metadata:
>    _filter = x: filterAttrs (k: v: k != "_module") x;
>  
> +  # FIXME(@Ma27) remove before 23.05. This is just a helper-type
> +  # because `mkRenamedOptionModule` doesn't work if `foo.bar` is renamed
> +  # to `foo.bar.baz`.
> +  submodule' = module: types.coercedTo

Doesn't that mean that we can remove the warning for `datasources` and `dashboards`?
(I actually noticed that the warning for dashboards triggers on datasources instead. Sigh, could've sworn I've fixed it)
