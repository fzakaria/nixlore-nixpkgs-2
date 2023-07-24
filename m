From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 22:37:03 +0000
Message-ID: <244941.rc1272826085@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272677427@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272677427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272826085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1018,58 +271,99 @@ in
> [...]
> +          ReadOnlyPaths = builtins.filter (x: x != null) (with cfg.settings; [
> +            defaultNotePath
> +            dhParamPath
> +            docsPath
> +            sslCertPath
> +            sslKeyPath
> +            viewPath
> +          ] ++ sslCAPath);

We could also just remove ReadOnlyPaths again and be slightly less hardened but also things would be simpler.
