From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 02:05:23 +0000
Message-ID: <107654.rc549053522@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549028909@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549028909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549053522
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-registration/default.nix b/pkgs/servers/matrix-registration/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # which has `matrix-registration` in its environment.
> +  passthru.alembic = alembic.overrideAttrs (old: {
> +    propagatedBuildInputs = old.propagatedBuildInputs ++ dbDrivers ++ [
> +      pkgs.matrix-registration
> +    ];
> +  });
> +
> +  meta = with stdenv.lib; {

Id actually recommend dropping lib entirely and just using stdenv.lib.
