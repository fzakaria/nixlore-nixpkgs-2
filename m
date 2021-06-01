From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 1.34.0 -> 1.35.0
Date: Tue, 01 Jun 2021 13:49:55 +0000
Message-ID: <124407.rc643121260@nixpkgs.nixlore.dev>
In-Reply-To: <124407.rc639360836@nixpkgs.nixlore.dev>
References: <124407@nixpkgs.nixlore.dev> <124407.rc639360836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124407#discussion_r643121260
X-GitHub-Login: andir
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

They seem rather core to the UX of synapse: https://github.com/matrix-org/synapse/blob/develop/tests/module_api/test_api.py#L52-L80

Isn't there a way to skip those tests that require redis?

Instead of disabling tests that seem very core to the spec we could add it to the test dependencies instead?

Since we have a NixOS VM test we can still do integration testing to make sure that it works without `hiredis` there.
