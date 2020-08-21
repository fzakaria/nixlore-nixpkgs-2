From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 06:10:34 +0000
Message-ID: <95880.rc474428311@nixpkgs.nixlore.dev>
In-Reply-To: <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev> <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#discussion_r474428311
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -212,10 +211,20 @@ in
> [...]
> +        '';
> +        example = literalExample ''
> +          {
> +            log_connections = true;
> +            log_statement = "'all'";
> +            logging_collector = true
> +            log_disconnections = true
> +            log_destination = lib.mkForce "'syslog'";

`${lib.mkForce "'syslog'"}` ?
