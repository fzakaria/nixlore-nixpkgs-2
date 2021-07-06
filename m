From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: bugfix for missing gstreamer dependencies
Date: Tue, 06 Jul 2021 07:59:49 +0000
Message-ID: <129393.rc664325257@nixpkgs.nixlore.dev>
In-Reply-To: <129393.patch.20d4e8bd392a@nixpkgs.nixlore.dev>
References: <129393@nixpkgs.nixlore.dev> <129393.patch.20d4e8bd392a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129393#discussion_r664325257
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -3,37 +3,117 @@
> [...]
> +        ${gstEnvVarName}=${
> +          escapeShellArg
> +            ( builtins.concatStringsSep ":"
> +                (map (x: "${gstLibSubDir x}") gstDependencies) )
> +        }"''$post"
> +
> +        export -- ${escapeShellArg gstEnvVarName}
> +        exec ${escapeShellArg psi-plus-exe} "$@"

This is a lot of changes. Have you tried an approach used in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/nheko/default.nix and https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/kaidan/default.nix insted?
