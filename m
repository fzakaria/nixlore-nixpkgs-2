From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] neo4j: 3.5.14 -> 4.3.3
Date: Wed, 01 Sep 2021 00:26:58 +0000
Message-ID: <136300.rc699758458@nixpkgs.nixlore.dev>
In-Reply-To: <136300.patch.b823eb22fd77@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev> <136300.patch.b823eb22fd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300#discussion_r699758458
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -35,25 +35,30 @@ let
> [...]
> +    dbms.directories.data=${cfg.directories.data}
> +    dbms.directories.logs=${cfg.directories.home}/logs
> +    dbms.directories.run=${cfg.directories.home}/run
>  
>      # HTTP Connector
>      ${optionalString (cfg.http.enable) ''
> -      dbms.connector.http.enabled=${boolToString cfg.http.enable}
> +      dbms.connector.http.enabled=${boolToString cfg.https.enable}

why do we change http to https, there is a separate https option right ?
