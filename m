From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Sun, 31 Jan 2021 18:22:01 +0000
Message-ID: <107440.rc567464138@nixpkgs.nixlore.dev>
In-Reply-To: <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r567464138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mix deps.get --only ${mixEnv}
> +  '';
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = sha256;
> +
> +  impureEnvVars = stdenvNoCC.lib.fetchers.proxyImpureEnvVars;

```suggestion
  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
```

stdenv.lib got recently deprecated and CI should fail when it is used.

@ofborg eval
