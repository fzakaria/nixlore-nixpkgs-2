From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: bugfix for missing gstreamer dependencies
Date: Tue, 06 Jul 2021 12:47:46 +0000
Message-ID: <129393.rc664522723@nixpkgs.nixlore.dev>
In-Reply-To: <129393.rc664325257@nixpkgs.nixlore.dev>
References: <129393@nixpkgs.nixlore.dev> <129393.rc664325257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129393#discussion_r664522723
X-GitHub-Login: unclechu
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

@misuzu thanks, I was looking for something like this. I didn’t know it was possible to patch existing wrapper this way. I tried to find some existing examples in nixpkgs but it seems I didn’t look carefully enough. I force-pushed a change, now it’s only few lines change. Please review.
