From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Sun, 18 Aug 2024 20:53:59 +0000
Message-ID: <227869.rc1721054355@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.9478a7ef8220@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.9478a7ef8220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1721054355
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    "fittrackee"
> +  ];
> +
> +  postgresqlTestSetupPost = ''
> +    export DATABASE_TEST_URL=postgresql://$PGUSER/$PGDATABAS?host=$PGHOST

Is this a typo
```suggestion
    export DATABASE_TEST_URL=postgresql://$PGUSER/$PGDATABASE?host=$PGHOST
```
Why do the tests still work?
