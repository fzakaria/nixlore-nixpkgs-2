From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 18:32:14 +0000
Message-ID: <119110.rc611228128@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611228128
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,354 @@
> [...]
> +      enable = true;
> +    };
> +
> +    services.redis = lib.mkMerge [
> +      (lib.mkIf redisActuallyCreateLocally {
> +        enable = true;
> +      })
> +      (lib.mkIf cfg.redis.enableUnixSocket {

```suggestion
      (lib.mkIf redisActuallyCreateLocally && cfg.redis.enableUnixSocket {
```
