From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 20:53:20 +0000
Message-ID: <107342.rc546924219@nixpkgs.nixlore.dev>
In-Reply-To: <107342.patch.5bd2aae0d31a@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev> <107342.patch.5bd2aae0d31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#discussion_r546924219
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -142,115 +209,65 @@ in
> [...]
> +
> +            _status=0
> +            trap "_status=1 _localstatus=\$?" ERR
> +
> +            ${
> +              let
> +                set' = mapAttrs (n: v: if isString v then noDepEntry v else v) set;
> +                withHeadlines = addAttributeName set';

With the above change, this would be just:

```suggestion
                withHeadlines = addAttributeName set;
```
