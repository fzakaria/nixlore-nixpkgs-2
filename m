From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 04:01:28 +0000
Message-ID: <107654.rc549061637@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549028909@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549028909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549061637
X-GitHub-Login: mweinelt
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

Heh, why the indirection though? `stdenv` isn't used anywhere else.
