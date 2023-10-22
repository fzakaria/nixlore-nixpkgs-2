From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Sun, 22 Oct 2023 22:26:12 +0000
Message-ID: <258030.rc1367979442@nixpkgs.nixlore.dev>
In-Reply-To: <258030.patch.d65c44534598@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.patch.d65c44534598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1367979442
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +      export VITE_APP_GITHASH=${gitHash}
> +      export VITE_APP_STASH_VERSION=v${version}
> +      export VITE_APP_NOLEGACY=true
> +
> +      yarn --offline run gqlgen
> +      yarn --offline build
> +      mv build $out
> +    '';

```suggestion
    buildPhase = ''
      runHook preBuild
      
      export HOME=$(mktemp -d)
      export VITE_APP_DATE="1970-01-01 00:00:00"
      export VITE_APP_GITHASH=${gitHash}
      export VITE_APP_STASH_VERSION=v${version}
      export VITE_APP_NOLEGACY=true

      yarn --offline run gqlgen
      yarn --offline build
      mv build $out
      
      runHook postBuild
    '';
```
