From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:47:54 +0000
Message-ID: <244941.rc1272739734@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272677427@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272677427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272739734
X-GitHub-Login: h7x4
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

Isn't it worse for the normal user to debug this when they set their ssl keys to be somewhere other than `/var/lib/hedgedoc`? With all the new hardening, not doing something equivalent to this would be a breaking change for users who have set their stuff to be outside `StateDirectory`.
