From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: move mail dependency from package to service
Date: Mon, 28 Feb 2022 15:21:55 +0000
Message-ID: <162225.rc815986649@nixpkgs.nixlore.dev>
In-Reply-To: <162225.patch.83edf7c1c89f@nixpkgs.nixlore.dev>
References: <162225@nixpkgs.nixlore.dev> <162225.patch.83edf7c1c89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162225#discussion_r815986649
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -103,6 +103,13 @@ let
>      )
>    );
>  
> +  mailOption =
> +    # add mail option to service if a mail is requested in config
> +    # this ugly match will be replaced by cleaner attribute check in
> +    # the near future
> +    if builtins.match "(.*[[:space:]])?mail[[:space:]].*" (lib.fileContents configFile) != null

I **think** this is an [IFD](https://nixos.wiki/wiki/Import_From_Derivation), because `fileContents` (a `readFile` in disguise) is applied on `configFile` (a `writeText` derivation in disguise). [But](https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-736779044):
> We cannot use IFD in NixOS/Nixpkgs. It's disabled on hydra.nixos.org to enforce this,
> not just because it's bad for Hydra but because it's bad for users
> (e.g. just evaluating a configuration could trigger an arbitrary amount of building).
