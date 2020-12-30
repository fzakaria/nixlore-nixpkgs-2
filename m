From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Wed, 30 Dec 2020 22:25:23 +0000
Message-ID: <107440.rc550344071@nixpkgs.nixlore.dev>
In-Reply-To: <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550344071
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = sha256;
> +
> +  impureEnvVars = stdenvNoCC.lib.fetchers.proxyImpureEnvVars;
> +  inherit meta;
> +})

I sometime see fetchers adding `} // removeAttrs args [ "pname" "version", ... ])` at the end so that the fetcher is more "hackable", should that apply here? Do we need to run some postConfigure/Download hooks?
