From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Tue, 31 Jan 2023 15:05:54 +0000
Message-ID: <212712.rc1092065876@nixpkgs.nixlore.dev>
In-Reply-To: <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1092065876
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,126 @@
> [...]
> +
> +    checkPhase = ''
> +      runHook preCheck
> +      export -f cargoCheckHook runHook
> +      dbus-run-session \
> +        --config-file=${dbus}/share/dbus-1/session.conf \
> +        -- bash -c cargoCheckHook
> +      runHook postCheck

Not sure if there’s a better way to do this. I didn’t find many uses of `export -f` in nixpkgs. I wanted to avoid just doing `cargo test` instead of using the existing `cargoCheckHook` that has a lot of useful functionality (and for consistency with other `buildRustPackage` drvs. Afaik there’s not a straightforward way to `dbus-run-session` without letting it exec.
