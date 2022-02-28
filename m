From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: move mail dependency from package to service
Date: Mon, 28 Feb 2022 15:24:58 +0000
Message-ID: <162225.rc815989621@nixpkgs.nixlore.dev>
In-Reply-To: <162225.rc815986649@nixpkgs.nixlore.dev>
References: <162225@nixpkgs.nixlore.dev> <162225.rc815986649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162225#discussion_r815989621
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

@martinetd, if confirmed, you should be able to workaround that [by using runCommand](https://github.com/ju1m/nixpkgs/pull/12/commits/08106b7fe5074e53fedfa55cb9b9a6dcef0b50c9).
