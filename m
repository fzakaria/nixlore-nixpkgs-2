From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add authKeyFile option
Date: Wed, 12 Jul 2023 12:48:43 +0000
Message-ID: <242703.rc1261130670@nixpkgs.nixlore.dev>
In-Reply-To: <242703.patch.7fc0e3334e18@nixpkgs.nixlore.dev>
References: <242703@nixpkgs.nixlore.dev> <242703.patch.7fc0e3334e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242703#discussion_r1261130670
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -49,6 +49,15 @@ in {
>          When set to `server` or `both`, IP forwarding will be enabled.
>        '';
>      };
> +
> +    authKeyFile = mkOption {
> +      type = with types; nullOr path;

Let's stay consistent with other existing options:

```suggestion
      type = types.nullOr types.path;
```
