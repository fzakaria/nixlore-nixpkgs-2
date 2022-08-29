From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:22:49 +0000
Message-ID: <186276.rc957084210@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc957069904@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc957069904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957084210
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +    shellHook = ''
> +      echo 'ATTENTION'
> +      echo 'to run the buildPhase'
> +      echo '  - ensure port 5432 is free and can be used by postgres'
> +      echo '  - run `eval "$buildPhase"`'
> +      ${args.shellHook or ""}
> +    '';

The user of `buildPgxExtension` should be notified about this somehow. I'll keep it as a comment at least.
