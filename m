From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 01 Nov 2023 13:55:21 +0000
Message-ID: <259357.rc1378834963@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358103594@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358103594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1378834963
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -111,29 +428,74 @@ in
> [...]
> +        description = "Quassel IRC client daemon";
>  
>          wantedBy = [ "multi-user.target" ];
> -        after = [ "network.target" ] ++ optional config.services.postgresql.enable "postgresql.service"
> -                                     ++ optional config.services.mysql.enable "mysql.service";
> +        after = [ "network.target" ]
> +          ++ optional config.services.postgresql.enable "postgresql.service"
> +          ++ optional config.services.mysql.enable "mysql.service";

I've removed the afters and added notes to the postgresql and ldap sections about the user adding them
