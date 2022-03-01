From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: move mail dependency from package to service
Date: Tue, 01 Mar 2022 01:05:58 +0000
Message-ID: <162225.rc816371485@nixpkgs.nixlore.dev>
In-Reply-To: <162225.rc815986649@nixpkgs.nixlore.dev>
References: <162225@nixpkgs.nixlore.dev> <162225.rc815986649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162225#discussion_r816371485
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

Indeed, much simpler ^^
