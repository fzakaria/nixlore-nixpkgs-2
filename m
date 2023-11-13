From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db-rest: init at 6.0.3
Date: Mon, 13 Nov 2023 18:38:06 +0000
Message-ID: <253655.rc1391522345@nixpkgs.nixlore.dev>
In-Reply-To: <253655.patch.a3625db6c40e@nixpkgs.nixlore.dev>
References: <253655@nixpkgs.nixlore.dev> <253655.patch.a3625db6c40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253655#discussion_r1391522345
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/db-rest/default.nix b/pkgs/servers/db-rest/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-ZWD1FmGJX+GUSa1h/dDnfXVIWKR6Z92nN5YP3bbGwcU=";
> +  dontNpmBuild = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    REDIS_URL="" ${nodejs_18}/bin/node ./build/index.js

```suggestion
    REDIS_URL="" node ./build/index.js
```

Quoting like that will use the wrong `node` (e.g. in cross scenarios)

(To be clear though the usage in `installPhase` is fine and will use the correct `node` since string coercion chooses host `node` rather by build `node`)
