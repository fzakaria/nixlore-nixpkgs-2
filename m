From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 16:31:53 +0000
Message-ID: <119110.rc611782329@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611782329
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,381 @@
> [...]
> +      { assertion = cfg.serviceEnvironmentFile == null || !lib.hasPrefix builtins.storeDir cfg.serviceEnvironmentFile;
> +          message = ''
> +            <option>services.peertube.serviceEnvironmentFile</option> points to
> +            a file in the Nix store. You should use a quoted absolute path to
> +            prevent this.
> +          '';
> +      }
> +      { assertion = cfg.redis.enableUnixSocket || (cfg.redis.host == null && cfg.redis.port == null);

```suggestion
      { assertion = !cfg.redis.enableUnixSocket || (cfg.redis.host == null && cfg.redis.port == null);
```
