From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cassandra_4: init
Date: Tue, 06 Dec 2022 12:47:10 +0000
Message-ID: <167515.rc1040931070@nixpkgs.nixlore.dev>
In-Reply-To: <167515.rc843987787@nixpkgs.nixlore.dev>
References: <167515@nixpkgs.nixlore.dev> <167515.rc843987787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167515#discussion_r1040931070
X-GitHub-Login: roberth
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

The previous versions run, log and test just fine with. It is redundant but harmless, so let's keep it simple.
