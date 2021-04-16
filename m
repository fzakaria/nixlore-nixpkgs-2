From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Fri, 16 Apr 2021 19:39:46 +0000
Message-ID: <113185.rc615083689@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc611680729@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc611680729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r615083689
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreddit.nix b/nixos/tests/libreddit.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +{
> +  name = "libreddit";
> +  meta.maintainers = with maintainers; [ fab ];
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    { services.libreddit.enable = true; };

> VM tests are expensive to run and should only be used when really necessary.

Maybe use `lowPrio`? Or add a `meta` that will build it only locally?
