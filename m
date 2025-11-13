From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Thu, 13 Nov 2025 17:07:56 +0000
Message-ID: <209181.rc2524269305@nixpkgs.nixlore.dev>
In-Reply-To: <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2524269305
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,140 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.services.fishnet;
> +
> +  format = pkgs.formats.ini {
> +    # Skip null values.
> +    mkKeyValue = k: v: if v == null then "" else lib.generators.mkKeyValueDefault { } "=" k v;

```suggestion
    mkKeyValue = k: v: lib.optionalString (v != null) (lib.generators.mkKeyValueDefault { } "=" k v);
```
Very much a nitpick, but since you use `optionalString` in `ExecStart` I think this would be better for consistency
