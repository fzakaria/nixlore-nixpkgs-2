From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Tue, 07 Feb 2023 01:11:39 +0000
Message-ID: <212712.rc1098075401@nixpkgs.nixlore.dev>
In-Reply-To: <212712.rc1092065876@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.rc1092065876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1098075401
X-GitHub-Login: NickCao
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

`export -f` is a neat trick! I was once hindered by the same issue (but on xvfb-run).
