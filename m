From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cassandra_4: init
Date: Wed, 06 Apr 2022 14:00:17 +0000
Message-ID: <167515.rc843987787@nixpkgs.nixlore.dev>
In-Reply-To: <167515.patch.7c456cf2edcf@nixpkgs.nixlore.dev>
References: <167515@nixpkgs.nixlore.dev> <167515.patch.7c456cf2edcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167515#discussion_r843987787
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -94,8 +102,20 @@ let
> [...]
> +      "-Xlog:gc=warning,heap*=warning,age*=warning,safepoint=warning,promotion*=warning"
>      ];
>  
> +  commonEnv = {
> +    # Sufficient for cassandra 2.x, 3.x
> +    CASSANDRA_CONF = "${cassandraEtc}";
> +
> +    # Required since cassandra 4

So should we use `optionals atLeast4` as well? Or is there no harm not doing it?
