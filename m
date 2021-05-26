From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 1.34.0 -> 1.35.0
Date: Wed, 26 May 2021 02:39:10 +0000
Message-ID: <124407.rc639360836@nixpkgs.nixlore.dev>
In-Reply-To: <124407.patch.c6a546e996d7@nixpkgs.nixlore.dev>
References: <124407@nixpkgs.nixlore.dev> <124407.patch.c6a546e996d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124407#discussion_r639360836
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -66,7 +67,11 @@ buildPythonApplication rec {
>    doCheck = !stdenv.isDarwin;
>  
>    checkPhase = ''
> -    ${lib.optionalString (!enableRedis) "rm -r tests/replication # these tests need the optional dependency 'hiredis'"}
> +    ${lib.optionalString (!enableRedis) ''
> +      # these tests need the optional dependency 'hiredis'
> +      rm -r tests/replication
> +      rm -r tests/module_api

Note I had to remove some more tests that have dependency on redis.
