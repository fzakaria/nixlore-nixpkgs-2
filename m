From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 1.34.0 -> 1.35.0
Date: Tue, 01 Jun 2021 14:22:45 +0000
Message-ID: <124407.rc643150754@nixpkgs.nixlore.dev>
In-Reply-To: <124407.rc639360836@nixpkgs.nixlore.dev>
References: <124407@nixpkgs.nixlore.dev> <124407.rc639360836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124407#discussion_r643150754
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

Removing both of these exceptions seems to have actually worked. I'm not sure why it failed for me 🤷.
