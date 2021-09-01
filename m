From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearch7: wrap elasticsearch-keystore
Date: Wed, 01 Sep 2021 06:33:08 +0000
Message-ID: <136255.rc699883063@nixpkgs.nixlore.dev>
In-Reply-To: <136255.patch.e889028f47f0@nixpkgs.nixlore.dev>
References: <136255@nixpkgs.nixlore.dev> <136255.patch.e889028f47f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136255#discussion_r699883063
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -147,9 +145,7 @@ in
>        path = [ pkgs.inetutils ];
>        environment = {
>          ES_HOME = cfg.dataDir;
> -        ES_JAVA_OPTS = toString (optional (!es6) [ "-Des.path.conf=${configDir}" ]
> -          ++ cfg.extraJavaOptions);
> -      } // optionalAttrs es6 {
> +        ES_JAVA_OPTS = toString cfg.extraJavaOptions;

The formatting done in the previous commit is especially not needed if this part gets removed eventually.
