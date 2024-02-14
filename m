From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: make coderepo paths accessible
Date: Wed, 14 Feb 2024 22:57:11 +0000
Message-ID: <236144.rc1490165061@nixpkgs.nixlore.dev>
In-Reply-To: <236144.patch.725dc4dd5e9f@nixpkgs.nixlore.dev>
References: <236144@nixpkgs.nixlore.dev> <236144.patch.725dc4dd5e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236144#discussion_r1490165061
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -461,6 +461,8 @@ in
>            after = [ "public-inbox-init.service" "public-inbox-watch.service" ];
>            requires = [ "public-inbox-init.service" ];
>            serviceConfig = {
> +            BindPathsReadOnly =

There's a typo, it should be `BindReadOnlyPaths`.
