From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: move mail dependency from package to service
Date: Mon, 28 Feb 2022 21:28:52 +0000
Message-ID: <162225.rc816263669@nixpkgs.nixlore.dev>
In-Reply-To: <162225.rc815986649@nixpkgs.nixlore.dev>
References: <162225@nixpkgs.nixlore.dev> <162225.rc815986649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162225#discussion_r816263669
X-GitHub-Login: martinetd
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

hmpf, yes it's a readFile. I knew it was ugly but I see it used in a few place so I didn't think it was forbidden...
I've worked around this by storing the file content in an intermediate `configText` variable instead, which is used both when writing file and for the match.
