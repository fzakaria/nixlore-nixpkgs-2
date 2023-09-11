From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: add support for NIX_NPM_TOKENS env var
Date: Mon, 11 Sep 2023 20:52:02 +0000
Message-ID: <251066.rc1322061727@nixpkgs.nixlore.dev>
In-Reply-To: <251066.rc1321715627@nixpkgs.nixlore.dev>
References: <251066@nixpkgs.nixlore.dev> <251066.rc1321715627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251066#discussion_r1322061727
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -165,7 +165,7 @@
>  
>        dontInstall = true;
>  
> -      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
> +      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];

Done! Apparently there still is no documentation on `fetchNpmDeps` in general so, uh, I didn't include an update to the tooling docs that apparently don't exist 😅
