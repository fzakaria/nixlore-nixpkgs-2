From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Sun, 31 Jan 2021 18:20:43 +0000
Message-ID: <107440.rc567464013@nixpkgs.nixlore.dev>
In-Reply-To: <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r567464013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,44 @@
> [...]
> +{ name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:
> +
> +with stdenvNoCC.lib;
> +
> +stdenvNoCC.mkDerivation ({
> +  name = "mix-deps-${name}-${version}";
> +
> +  phases = [ "configurePhase" "downloadPhase" ];

```suggestion
```

Please do not overwrite phases. Disable the ones you do not want to run with ``dontBuild = true;``. downloadPhase is a non standard phase, right? I am not sure if it is allowed in such context.
