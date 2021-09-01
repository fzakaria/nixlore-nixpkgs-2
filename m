From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearch7: wrap elasticsearch-keystore
Date: Wed, 01 Sep 2021 06:31:01 +0000
Message-ID: <136255.rc699881061@nixpkgs.nixlore.dev>
In-Reply-To: <136255.patch.e889028f47f0@nixpkgs.nixlore.dev>
References: <136255@nixpkgs.nixlore.dev> <136255.patch.e889028f47f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136255#discussion_r699881061
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -146,8 +147,8 @@ in {
>        path = [ pkgs.inetutils ];
>        environment = {
>          ES_HOME = cfg.dataDir;
> -        ES_JAVA_OPTS = toString ( optional (!es6) [ "-Des.path.conf=${configDir}" ]
> -                                  ++ cfg.extraJavaOptions);
> +        ES_JAVA_OPTS = toString (optional (!es6) [ "-Des.path.conf=${configDir}" ]
> +          ++ cfg.extraJavaOptions);

Are these formatting changes necessary? It'd be easier to review this with all of them removed / part of a single commit with the title: `elasticsearch7: formatting changes`.
