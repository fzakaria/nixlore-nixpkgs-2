From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mya: init at 1.0.0
Date: Thu, 29 Jun 2023 11:47:55 +0000
Message-ID: <240405.rc1246511527@nixpkgs.nixlore.dev>
In-Reply-To: <240405.r1505120907@nixpkgs.nixlore.dev>
References: <240405@nixpkgs.nixlore.dev> <240405.r1505120907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240405#discussion_r1246511527
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/myanimelist-cli/default.nix b/pkgs/applications/misc/myanimelist-cli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Where to one: https://myanimelist.net/apiconfig, select the type "other".
> +  # Alternatively, set the env var MYANIMELIST_CLIENT_ID
> +  postPatch = lib.optionalString (myanimelistClientId != null) ''
> +    substituteInPlace src/mya.c \
> +      --replace \
> +        '    "YOUR TOKEN HERE"' \
> +        '    "'${lib.escapeShellArg myanimelistClientId}'"'
> +  '';

We should omit this. I'm not 100% sure how sensitive the client ID is, but the environment variable seems perfectly reasonable, no need to make the client ID world-readable in the nix store.

edit: fwiw, the MAL page recommends "Client ID and Client Secret must not be disclosed."
